From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authsock-filter: init at 0.1.39
Date: Fri, 09 Jan 2026 09:19:34 +0000
Message-ID: <478334.rc2675435345@nixpkgs.nixlore.dev>
In-Reply-To: <478334@nixpkgs.nixlore.dev>
References: <478334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478334#discussion_r2675435345
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authsock-filter/package.nix b/pkgs/by-name/au/authsock-filter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cargoHash = "sha256-qTEhsUeWF56ttAuUHaRACT1/Ed4TQBO2DW4cyQuIa4U=";
> +
> +  meta = {
> +    description = "SSH agent proxy with filtering and logging";
> +    homepage = "https://github.com/kawaz/authsock-filter";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

Consider adding yourself as maintainer.
