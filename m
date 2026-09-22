From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arf: init at 0.6.0
Date: Tue, 22 Sep 2026 08:08:15 +0000
Message-ID: <507808.rc4069610408@nixpkgs.nixlore.dev>
In-Reply-To: <507808.patch.18a3a82fa24f@nixpkgs.nixlore.dev>
References: <507808@nixpkgs.nixlore.dev> <507808.patch.18a3a82fa24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507808#discussion_r4069610408
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  meta = {
> +    description = "Alternative R Frontend — a modern R console written in Rust";
> +    homepage = "https://github.com/eitsupi/arf";
> +    changelog = "https://github.com/eitsupi/arf/releases/tag/${finalAttrs.tag}";
> +    license = lib.licenses.mit;
> +    mainProgram = "arf";
> +    maintainers = [ lib.maintainers.brancengregory ];

Would you mind adding me to the maintainers as well?
