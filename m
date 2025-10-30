From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvtop
Date: Thu, 30 Oct 2025 14:03:01 +0000
Message-ID: <456940.c3468182154@nixpkgs.nixlore.dev>
In-Reply-To: <456940@nixpkgs.nixlore.dev>
References: <456940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456940#issuecomment-3468182154
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra definitely shouldn’t be building this because CUDA packages have an unfree license.

As for why it’s marked broken: since #437723 CUDA packages require `config.cudaSupport` be enabled.

See also:

- #456510 
- #456908
