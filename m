From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.beetcamp: init at 0.22.0
Date: Fri, 22 Aug 2025 04:11:34 +0000
Message-ID: <428185.rc2292643714@nixpkgs.nixlore.dev>
In-Reply-To: <428185.patch.290fffd83498@nixpkgs.nixlore.dev>
References: <428185@nixpkgs.nixlore.dev> <428185.patch.290fffd83498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428185#discussion_r2292643714
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    rich-tables
> +    filelock
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Bandcamp autotagger source for beets (http://beets.io)";

probably should list platforms but etc etc why did nobody write a tool to bug you about it
