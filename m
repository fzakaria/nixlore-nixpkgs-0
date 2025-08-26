From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.5.3 -> 8.2.1
Date: Tue, 26 Aug 2025 18:50:56 +0000
Message-ID: <434597.rc2301847623@nixpkgs.nixlore.dev>
In-Reply-To: <434597.patch.c57f0d66c1fe@nixpkgs.nixlore.dev>
References: <434597@nixpkgs.nixlore.dev> <434597.patch.c57f0d66c1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434597#discussion_r2301847623
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix

I don't think the `postPatch` is required anymore. I cannot find "TargetFramework" (singular) in the upstream. It seems to have been fixed upstream in this commit: https://github.com/cyanfish/naps2/commit/aec8b651672154afbc113e14472aada410949f95#diff-ec249ca54b52d18b38d6705bd95b96662b9a944c56f1251894704405f49ad0eb.
