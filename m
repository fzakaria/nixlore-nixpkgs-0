From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vinegar: 1.8.1 -> 1.9.3
Date: Fri, 09 Jan 2026 18:51:54 +0000
Message-ID: <478101.rc2677267369@nixpkgs.nixlore.dev>
In-Reply-To: <478101.patch.2826676309a0@nixpkgs.nixlore.dev>
References: <478101@nixpkgs.nixlore.dev> <478101.patch.2826676309a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478101#discussion_r2677267369
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -24,16 +23,26 @@
> [...]
> +  # Based on wine 10.20
> +  kombuchaPatches = fetchFromGitHub {
> +    name = "kombucha";
> +    owner = "vinegarhq";
> +    repo = "kombucha";
> +    rev = "80f87fdbaae2a42bd66e41319054798fdf30fbe6";
> +    hash = "sha256-ePBJj1YyHVdlDzyE6dLVl6FMImw3SJFw04vP2o1Tk6M=";
> +    meta.license = lib.licenses.unfree; # No license

If there's no license, why are you setting it to `unfree` ?  I see it done elsewhere, but not sure why...
