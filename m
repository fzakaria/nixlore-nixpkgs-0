From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.getOutput: return package as-is when output is missing
Date: Thu, 30 Oct 2025 23:46:53 +0000
Message-ID: <456905.c3470729590@nixpkgs.nixlore.dev>
In-Reply-To: <456905@nixpkgs.nixlore.dev>
References: <456905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456905#issuecomment-3470729590
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, looks like bootstrap depends on the fallback to `out` instead of returning the package back unchanged and with this PR contains references which is isn't allowed to 🫠
