From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Mon, 11 May 2026 22:42:01 +0000
Message-ID: <519117.rc3222596927@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.1ee6dd7581c4@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.1ee6dd7581c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3222596927
X-GitHub-Login: timschumi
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

I do realize that this particular line is probably inherited from `gpu-screen-recorder`, but do we actually have something in here that is x86_64-only?
