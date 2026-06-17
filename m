From: "davidlghellin" <davidlghellin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlparams: init at 6.2.0
Date: Wed, 17 Jun 2026 21:22:38 +0000
Message-ID: <532393.rc3431551352@nixpkgs.nixlore.dev>
In-Reply-To: <532393.rc3431007064@nixpkgs.nixlore.dev>
References: <532393@nixpkgs.nixlore.dev> <532393.rc3431007064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532393#discussion_r3431551352
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlparams/default.nix b/pkgs/development/python-modules/sqlparams/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    description = "Convert DB API 2.0 named/numeric parameter styles to the style a driver supports";
> +    homepage = "https://github.com/cpburnz/python-sql-parameters";
> +    changelog = "https://github.com/cpburnz/python-sql-parameters/blob/v${version}/CHANGES.rst";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ davidlghellin ];
> +  };
> +}

done
