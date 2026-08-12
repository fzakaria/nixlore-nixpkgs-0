From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Wed, 12 Aug 2026 09:23:26 +0000
Message-ID: <550844.rc3765147412@nixpkgs.nixlore.dev>
In-Reply-To: <550844.patch.263283be75d3@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev> <550844.patch.263283be75d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#discussion_r3765147412
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -29,17 +30,25 @@
> [...]
>      repo = "fastmcp";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-1W5NbWIULxFXGSozZEeITcPt1EbY6IsJLQdyevcn9BI=";
> +    hash = "sha256-EysVbtFbop5ENupc9T5EmtUSZ8osVtQSzpwa6rea/OQ=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
    # TODO: remove when updating to the next release
    (fetchpatch {
```
