From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat
Date: Sat, 21 Feb 2026 08:18:02 +0000
Message-ID: <491419.c3938439253@nixpkgs.nixlore.dev>
In-Reply-To: <491419@nixpkgs.nixlore.dev>
References: <491419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491419#issuecomment-3938439253
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check in `nix repl` something like that: `:p nixosConfigurations.****.pkgs.cudaPackages_****.cuda_compat`
It should return an error, that it's not available on the requested platform. If not, then set `allowUnsupportedSystem = true;` to `false`.
