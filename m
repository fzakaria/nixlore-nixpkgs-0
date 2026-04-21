From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnox: init at 1.20.0
Date: Tue, 21 Apr 2026 10:10:42 +0000
Message-ID: <511494.rc3116666006@nixpkgs.nixlore.dev>
In-Reply-To: <511494.patch.0cad835b0178@nixpkgs.nixlore.dev>
References: <511494@nixpkgs.nixlore.dev> <511494.patch.0cad835b0178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511494#discussion_r3116666006
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fn/fnox/package.nix b/pkgs/by-name/fn/fnox/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Flexible secret management tool supporting multiple providers and encryption methods";
> +    homepage = "https://github.com/jdx/fnox";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ tiptenbrink ];
> +    mainProgram = "fnox";

minor: I think mainProgram is not needed when the program name == pname
