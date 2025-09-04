From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/overlays: mention that final/prev are used
Date: Thu, 04 Sep 2025 19:00:08 +0000
Message-ID: <439953.rc2323192669@nixpkgs.nixlore.dev>
In-Reply-To: <439953.rc2320045391@nixpkgs.nixlore.dev>
References: <439953@nixpkgs.nixlore.dev> <439953.rc2320045391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439953#discussion_r2323192669
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -42,7 +42,7 @@ Because overlays that are set in NixOS configuration do not affect non-NixOS ope
>  
>  ## Defining overlays {#sec-overlays-definition}
>  
> -Overlays are Nix functions which accept two arguments, conventionally called `self` and `super`, and return a set of packages. For example, the following is a valid overlay.
> +Overlays are Nix functions which accept two arguments, conventionally called either `self` and `super` or `final` and `prev`, and return a set of packages. For example, the following is a valid overlay.
>  
>  ```nix
>  self: super:

done
