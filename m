From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Thu, 26 Mar 2026 00:52:59 +0000
Message-ID: <503456.rc2991872645@nixpkgs.nixlore.dev>
In-Reply-To: <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r2991872645
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  distormVersion ? "3.5.2b",
> +  distormHash ? "sha256-2ftEV3TMS3HT7f96k+Pwt3Mm31fVEXcHpcbbz05jycU=",
> +
> +  baseSrc ? (
> +    fetchFromGitHub {
> +      owner = "BnuuySolutions";
> +      repo = "SteamVRLinuxFixes";
> +      rev = "v${version}";

```suggestion
      tag = "v${version}";
```
