From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: init at 0.1.6
Date: Thu, 11 Sep 2025 06:10:21 +0000
Message-ID: <436754.rc2338758013@nixpkgs.nixlore.dev>
In-Reply-To: <436754.patch.00bb68554ede@nixpkgs.nixlore.dev>
References: <436754@nixpkgs.nixlore.dev> <436754.patch.00bb68554ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436754#discussion_r2338758013
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    "hook_impl"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/j178/prek";
> +    description = "Better `pre-commit`, re-engineered in Rust ";
> +    changelog = "https://github.com/j178/prek/releases/tag/v${version}";
> +    license = with lib.licenses; [ mit ];

don't really see any reason to use a with here.
