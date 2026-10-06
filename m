From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Tue, 06 Oct 2026 16:06:36 +0000
Message-ID: <566366.rc4197656809@nixpkgs.nixlore.dev>
In-Reply-To: <566366.patch.29d49faeb20a@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.patch.29d49faeb20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4197656809
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    # TZ=America/Boise is not picked up in the darwin sandbox and falls back to UTC
> +    "test_log_timestamp_timezone_local"
> +  ];
> +
> +  pythonImportsCheck = [ "durdraw" ];
> +
> +  meta = {
> +    description = "ASCII, Unicode and ANSI art editor";

Can you pull in some stuff from #501816

Such as the long description here

    longDescription = ''
      Terminal-based ASCII, ANSI and Unicode art editor for Unix-like systems.
      Supports frame-based animation, custom themes, 256-color and 16-color
      modes, terminal mouse input, IRC color export, Unicode and Code Page 437
      block characters, and PNG/GIF export via ansilove.
