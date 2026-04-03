From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-qs: 0.0.10 -> 0.0.12
Date: Fri, 03 Apr 2026 21:47:16 +0000
Message-ID: <505125.rc3034516892@nixpkgs.nixlore.dev>
In-Reply-To: <505125.patch.3e8e73b859a0@nixpkgs.nixlore.dev>
References: <505125@nixpkgs.nixlore.dev> <505125.patch.3e8e73b859a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505125#discussion_r3034516892
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
> @@ -26,19 +26,15 @@
> [...]
> +  version = "0.0.12";
>  
>    src = fetchFromGitHub {
>      owner = "noctalia-dev";
>      repo = "noctalia-qs";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-tscUYNjBfi52Uwu40epdAhoFztsmroKBEBvr22oCnv4=";
> +    hash = "sha256-IEZVaQso38tHk3DwtXgd9wSAOXo5q96kjZib5OJ89fE=";

```suggestion
    hash = "sha256-79JP2QTdvp1jg7HGxAW+xzhzhLnlKUi8yGXq9nDCeH0=";
```
Looks like the `v0.0.12` tag may have been moved upstream?
