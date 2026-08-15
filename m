From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esp-config: init at 0.7.0
Date: Sat, 15 Aug 2026 16:38:59 +0000
Message-ID: <538384.rc3789780806@nixpkgs.nixlore.dev>
In-Reply-To: <538384.patch.043d6c5b5edb@nixpkgs.nixlore.dev>
References: <538384@nixpkgs.nixlore.dev> <538384.patch.043d6c5b5edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538384#discussion_r3789780806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esp-config/package.nix b/pkgs/by-name/es/esp-config/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Configure projects using esp-hal and related packages";
> +    homepage = "https://github.com/esp-rs/esp-hal/tree/main/esp-config";
> +    changelog = "https://github.com/esp-rs/esp-hal/blob/esp-config-v${finalAttrs.version}/esp-config/CHANGELOG.md";
> +    mainProgram = "esp-config";
> +    license = with lib.licenses; [

Please use a compound license
