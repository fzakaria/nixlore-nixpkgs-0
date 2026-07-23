From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 23 Jul 2026 22:59:49 +0000
Message-ID: <544993.rc3641906696@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3641906696
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://rocq-prover.org";
> +    description = "RocqIDE user interface for the Rocq proof assistant";
> +    mainProgram = "rocqide";
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = [ ];

Add yourself as maintainer
