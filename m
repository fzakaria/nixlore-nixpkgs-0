From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Tue, 06 Oct 2026 11:18:34 +0000
Message-ID: <570679.rc4194610921@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4190306495@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4190306495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4194610921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -9,7 +9,7 @@ let
>    cfg = config.services.paperless;
>    opt = options.services.paperless;
>  
> -  defaultUser = "paperless";
> +  defaultUsername = "paperless";

It is just naming, we don't need to bikesheed and rather focus on your actual problem :)
