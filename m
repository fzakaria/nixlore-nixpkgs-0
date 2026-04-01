From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: init at 3.8.3
Date: Wed, 01 Apr 2026 02:14:15 +0000
Message-ID: <474728.rc3019381071@nixpkgs.nixlore.dev>
In-Reply-To: <474728.patch.8a38b2e9f92f@nixpkgs.nixlore.dev>
References: <474728@nixpkgs.nixlore.dev> <474728.patch.8a38b2e9f92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474728#discussion_r3019381071
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  pname = "cc-switch";
> +  version = "3.12.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "farion1231";
> +    repo = "cc-switch";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
Sorry for the nitpick, but I think the preferred way to do this is to use tag: https://github.com/NixOS/nixpkgs/blob/1b4784298809210d460580640d8cd022cb5760f1/doc/build-helpers/fetchers.chapter.md?plain=1#L770-L771
