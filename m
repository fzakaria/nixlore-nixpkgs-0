From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Wed, 15 Apr 2026 02:15:11 +0000
Message-ID: <503416.rc3083569817@nixpkgs.nixlore.dev>
In-Reply-To: <503416.rc3081111103@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev> <503416.rc3081111103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#discussion_r3083569817
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  preInstall = ''
> +    mkdir -p "$out/share/icons/hicolor/scalable/apps"
> +    cp -r resources/icons "$out/share"
> +    cp resources/wayle-settings.svg "$out/share/icons/hicolor/scalable/apps"
> +  '';
> +  postInstall =
> +    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
> +      # bash

> Perhaps you are confused? These comments hint treesitter to highlight strings as another language

Yeah I was confused. It makes sense now.
