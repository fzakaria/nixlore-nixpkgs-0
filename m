From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_transmission=5F4:_4.0.6_=E2=86=92_4.1.0?=
Date: Fri, 30 Jan 2026 13:05:52 +0000
Message-ID: <457906.rc2746176920@nixpkgs.nixlore.dev>
In-Reply-To: <457906.patch.d3f0b664a120@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev> <457906.patch.d3f0b664a120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906#discussion_r2746176920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -62,30 +65,16 @@ let
> [...]
>    pname = "transmission";
> -  version = "4.0.6";
> +  version = "4.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "transmission";
>      repo = "transmission";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
