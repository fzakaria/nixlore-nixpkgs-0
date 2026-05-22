From: "AhmedAmrNabil" <AhmedAmrNabil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Fri, 22 May 2026 13:19:05 +0000
Message-ID: <519117.rc3288634886@nixpkgs.nixlore.dev>
In-Reply-To: <519117.rc3222596927@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.rc3222596927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3288634886
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    description = "Notification in the style of ShadowPlay";
> +    homepage = "https://git.dec05eba.com/gpu-screen-recorder-notification/about";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "gsr-notify";
> +    maintainers = with lib.maintainers; [
> +      AhmedAmr
> +    ];
> +    platforms = [ "x86_64-linux" ];

https://github.com/NixOS/nixpkgs/pull/520251 is merged now, should I update the meta tags for the new packages here?
