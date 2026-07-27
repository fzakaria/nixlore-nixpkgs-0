From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmaze: init at 1.18.0
Date: Mon, 27 Jul 2026 09:30:10 +0000
Message-ID: <497038.rc3655935258@nixpkgs.nixlore.dev>
In-Reply-To: <497038.patch.dddf4d6a376b@nixpkgs.nixlore.dev>
References: <497038@nixpkgs.nixlore.dev> <497038.patch.dddf4d6a376b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497038#discussion_r3655935258
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmaze/package.nix b/pkgs/by-name/tm/tmaze/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ alsa-lib ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Simple multiplatform maze solving game for terminal";
> +    homepage = "https://github.com/ur-fault/TMaze";
> +    license = lib.licenses.free // {

This is an unfree license:

>  The software or a modified version of the software must be available free of charge
and the user must not be restricted in any way from using the software for free.
> The exception is if a part of the software used in another work constitutes only a small
and insignificant part of the software as such.
