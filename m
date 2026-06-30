From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: unstable-2021-10-27 -> 0-unstable-2026-06-05; lepton: remove
Date: Tue, 30 Jun 2026 18:02:47 +0000
Message-ID: <536806.rc3500879541@nixpkgs.nixlore.dev>
In-Reply-To: <536806.rc3500832831@nixpkgs.nixlore.dev>
References: <536806@nixpkgs.nixlore.dev> <536806.rc3500832831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536806#discussion_r3500879541
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gb-backup/package.nix b/pkgs/by-name/gb/gb-backup/package.nix
> @@ -1,36 +1,30 @@
> [...]
> -  nativeBuildInputs = [ makeWrapper ];
> -
> -  nativeCheckInputs = [ lepton ];
> -
> -  postFixup = ''
> -    wrapProgram $out/bin/gb --prefix PATH : ${lib.makeBinPath [ lepton ]}
> -  '';
> +  buildInputs = [ fuse ];

I didn't know that. My deal was more for lepton. Ill try building it without fuse to see if it yells.
