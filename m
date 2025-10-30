From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 14:17:05 +0000
Message-ID: <456928.c3468253340@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3468253340
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forcing `config.cudaSupport = true` to use anything CUDA seems excessive since that means some very large packages need to be rebuilt (e.g. Firefox).

I can confirm that, for my usage, patching out the assertion requiring `config.cudaSupport` resolves the marked-broken eval failure.
