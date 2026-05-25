From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oshu: init at 2.0.3
Date: Mon, 25 May 2026 15:41:59 +0000
Message-ID: <523713.rc3298979185@nixpkgs.nixlore.dev>
In-Reply-To: <523713.rc3298336639@nixpkgs.nixlore.dev>
References: <523713@nixpkgs.nixlore.dev> <523713.rc3298336639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523713#discussion_r3298979185
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oshu/package.nix b/pkgs/by-name/os/oshu/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +  checkTarget = "check";
> +
> +  doInstallCheck = true;
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/oshu";

Initailly, I assumed it might not follow the usual "program --version" convention, but it does follows it. so removed the line.
