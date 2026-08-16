From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.4.3
Date: Sun, 16 Aug 2026 12:27:10 +0000
Message-ID: <540045.rc3791740025@nixpkgs.nixlore.dev>
In-Reply-To: <540045.patch.dd761b1034bc@nixpkgs.nixlore.dev>
References: <540045@nixpkgs.nixlore.dev> <540045.patch.dd761b1034bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540045#discussion_r3791740025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/repl-session/default.nix b/pkgs/development/python-modules/repl-session/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "repl_session"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Runs a session with a Read-Eval-Print-Loop (REPL)";
> +    homepage = "https://pypi.org/project/repl-session";

I would prefer the github link here, especially because pypi does not backlink
