From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobs.gg: fix version
Date: Wed, 29 Jul 2026 07:31:08 +0000
Message-ID: <546870.rc3671967755@nixpkgs.nixlore.dev>
In-Reply-To: <546870.patch.7533c206c136@nixpkgs.nixlore.dev>
References: <546870@nixpkgs.nixlore.dev> <546870.patch.7533c206c136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546870#discussion_r3671967755
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blobs_gg/package.nix b/pkgs/by-name/bl/blobs_gg/package.nix
> @@ -10,7 +10,7 @@ let
>  in
>  stdenvNoCC.mkDerivation {
>    pname = "blobs.gg";
> -  version = "unstable-2019-07-24";
> +  version = "0-unstable-2019-07-24";
>  
>    src = fetchurl {
>      url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/blobs_gg.zip";

The src is dead, while you're at it can you fix this as well?

```
❯ curl https://git.pleroma.social/pleroma/emoji-index/-/raw/e764ba00b9c34524e3ff3ffd19a44fa2a5c296a5/packs/blobs_gg.zip
Not found.
```

From a quick look: i can see that they switched from GitLab to Forgejo.
