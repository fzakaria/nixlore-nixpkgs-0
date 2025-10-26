From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-getter: fix build with cmake4
Date: Sun, 26 Oct 2025 00:32:44 +0000
Message-ID: <454200.rc2463139689@nixpkgs.nixlore.dev>
In-Reply-To: <454200.patch.15cf89dd7a2f@nixpkgs.nixlore.dev>
References: <454200@nixpkgs.nixlore.dev> <454200.patch.15cf89dd7a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454200#discussion_r2463139689
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http-getter/package.nix b/pkgs/by-name/ht/http-getter/package.nix
> @@ -18,6 +19,14 @@ stdenv.mkDerivation {
>      sha256 = "0plyqqwfm9bysichda0w3akbdxf6279wd4mx8mda0c4mxd4xy9nl";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "cmake4-fix";
> +      url = "https://github.com/tohojo/http-getter/commit/a3646c4cd5f4558f942c2323bbeb83d82a6ce8c1.patch?full_index=1";
> +      sha256 = "sha256-/fQP0AlEKm/hDj9POGjdAPoW4Z+UExaNnk9PbvW22uE=";

sorry to bother you for this:
```suggestion
      hash = "sha256-/fQP0AlEKm/hDj9POGjdAPoW4Z+UExaNnk9PbvW22uE=";
```
