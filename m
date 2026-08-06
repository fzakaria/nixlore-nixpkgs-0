From: "whyshouldibother" <whyshouldibother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speakoflow: init at 1.0.2
Date: Thu, 06 Aug 2026 10:08:52 +0000
Message-ID: <547446.rc3727833571@nixpkgs.nixlore.dev>
In-Reply-To: <547446.rc3726034098@nixpkgs.nixlore.dev>
References: <547446@nixpkgs.nixlore.dev> <547446.rc3726034098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547446#discussion_r3727833571
X-GitHub-Login: whyshouldibother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakoflow/package.nix b/pkgs/by-name/sp/speakoflow/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    cp -r ${appimageContents}/usr/share/icons $out/share/
> +
> +    desktop-file-install \
> +      --dir=$out/share/applications \
> +      ${appimageContents}/usr/share/applications/SpeakoFlow.desktop
> +  '';
> +  meta = with lib; {

I have added myself as a maintiner here. Please look into it.
