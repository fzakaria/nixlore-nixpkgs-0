From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contact: init at 1.3.16
Date: Mon, 21 Jul 2025 17:50:58 +0000
Message-ID: <427048.rc2219869745@nixpkgs.nixlore.dev>
In-Reply-To: <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
References: <427048@nixpkgs.nixlore.dev> <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427048#discussion_r2219869745
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/contact/package.nix b/pkgs/by-name/co/contact/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/pdxlocations/contact";
> +    description = "Console UI for Meshtastic";
> +    mainProgram = "contact";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      sarcasticadmin
> +    ];

Should set the `platforms` attribute. I looks like it really only supports Linux and Darwin.
https://github.com/pdxlocations/contact/blob/fe9807558291b1e40ecc30f478d2c4265a28741f/contact/message_handlers/rx_handler.py#L36-L67
