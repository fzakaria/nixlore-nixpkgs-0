From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 01 Aug 2026 22:04:55 +0000
Message-ID: <548235.rc3696760692@nixpkgs.nixlore.dev>
In-Reply-To: <548235.patch.c034289df5d9@nixpkgs.nixlore.dev>
References: <548235@nixpkgs.nixlore.dev> <548235.patch.c034289df5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548235#discussion_r3696760692
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchFromGitHub {
>      owner = "symless";
> -    repo = "synergy-core";
> +    repo = "synergy";

```
this path will be fetched (5.0 MiB download, 17.2 MiB unpacked):
  /nix/store/xl8rr6wb5qndjx1c1rk5lh3zr1z17bdc-source
copying path '/nix/store/xl8rr6wb5qndjx1c1rk5lh3zr1z17bdc-source' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/hdy9913sc7v8n18jm2ak08y0v2swx7i5-source.drv'...
source> structuredAttrs is enabled
source> exporting https://github.com/symless/synergy.git (rev 1.14.6.19-stable) into /nix/store/xl8rr6wb5qndjx1c1rk5lh3zr1z17bdc-source
source> Initialized empty Git repository in /nix/store/xl8rr6wb5qndjx1c1rk5lh3zr1z17bdc-source/.git/
source> fatal: couldn't find remote ref refs/tags/1.14.6.19-stable
source> remote: Enumerating objects: 962, done.
source> remote: Counting objects: 100% (962/962), done.
source> remote: Compressing objects: 100% (709/709), done.
source> remote: Total 962 (delta 349), reused 381 (delta 228), pack-reused 0 (from 0)
source> Receiving objects: 100% (962/962), 2.40 MiB | 17.84 MiB/s, done.
source> Resolving deltas: 100% (349/349), done.
source> From https://github.com/symless/synergy
source>  * branch            HEAD       -> FETCH_HEAD
source> fatal: Not a valid object name
source> Unrecognized git object type:
source> Unable to checkout refs/tags/1.14.6.19-stable from https://github.com/symless/synergy.git.
error: Cannot build '/nix/store/hdy9913sc7v8n18jm2ak08y0v2swx7i5-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xl8rr6wb5qndjx1c1rk5lh3zr1z17bdc-source
       Last 15 log lines:
       > structuredAttrs is enabled
       > exporting https://github.com/symless/synergy.git (rev 1.14.6.19-stable) into /nix/store/xl8rr6wb5qndjx1c1rk5lh3zr1z17bdc-source
       > Initialized empty Git repository in /nix/store/xl8rr6wb5qndjx1c1rk5lh3zr1z17bdc-source/.git/
       > fatal: couldn't find remote ref refs/tags/1.14.6.19-stable
       > remote: Enumerating objects: 962, done.
       > remote: Counting objects: 100% (962/962), done.
       > remote: Compressing objects: 100% (709/709), done.
       > remote: Total 962 (delta 349), reused 381 (delta 228), pack-reused 0 (from 0)
       > Receiving objects: 100% (962/962), 2.40 MiB | 17.84 MiB/s, done.
       > Resolving deltas: 100% (349/349), done.
       > From https://github.com/symless/synergy
       >  * branch            HEAD       -> FETCH_HEAD
       > fatal: Not a valid object name
       > Unrecognized git object type:
       > Unable to checkout refs/tags/1.14.6.19-stable from https://github.com/symless/synergy.git.
       For full logs, run:
         nix log /nix/store/hdy9913sc7v8n18jm2ak08y0v2swx7i5-source.drv
```
