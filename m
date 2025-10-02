From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts-mod-vault: init at 1.3.0
Date: Thu, 02 Oct 2025 18:39:54 +0000
Message-ID: <447885.rc2399743258@nixpkgs.nixlore.dev>
In-Reply-To: <447885.rc2399410916@nixpkgs.nixlore.dev>
References: <447885@nixpkgs.nixlore.dev> <447885.rc2399410916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447885#discussion_r2399743258
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -17,25 +18,21 @@ flutter329.buildFlutterApplication rec {
> [...]
> +    icon = tts-mod-vault;
>      comment = "Tabletop Simulator Mod Vault";
>      desktopName = "TTS Mod Vault";
>      categories = [ "Utility" ];
> -  };
> +  }) ];
> +
> +  nativeBuildInputs = [copyDesktopItems];

weird, vscode usually does it automatically. Ran it and updated
