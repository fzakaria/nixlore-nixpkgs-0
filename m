From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fence: init at 0.1.32
Date: Sun, 25 Jan 2026 13:12:23 +0000
Message-ID: <481033.rc2725503645@nixpkgs.nixlore.dev>
In-Reply-To: <481033.rc2724766628@nixpkgs.nixlore.dev>
References: <481033@nixpkgs.nixlore.dev> <481033.rc2724766628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481033#discussion_r2725503645
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fence/package.nix b/pkgs/by-name/fe/fence/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "-X=main.gitCommit=${finalAttrs.src.rev}"
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    bubblewrap
> +    socat
> +    bpftrace
> +  ];

Hm, that could be, let me check that.
