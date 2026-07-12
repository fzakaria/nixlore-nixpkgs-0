From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chordsketch: init at 0.2.0
Date: Sun, 12 Jul 2026 12:53:57 +0000
Message-ID: <510263.rc3566334470@nixpkgs.nixlore.dev>
In-Reply-To: <510263.patch.e86ff34ccf45@nixpkgs.nixlore.dev>
References: <510263@nixpkgs.nixlore.dev> <510263.patch.e86ff34ccf45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510263#discussion_r3566334470
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chordsketch/package.nix b/pkgs/by-name/ch/chordsketch/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cargoTestFlags = [ "--package" "chordsketch" ];
> +
> +  meta = {
> +    description = "ChordPro file format renderer and CLI (text, HTML, PDF)";
> +    homepage = "https://github.com/koedame/chordsketch";
> +    changelog = "https://github.com/koedame/chordsketch/blob/main/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

You can add yourself in maintainer-list.nix. New packages should have a maintainer
