From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysrepo: init at 3.7.11
Date: Sun, 08 Mar 2026 20:58:11 +0000
Message-ID: <460480.rc2902412444@nixpkgs.nixlore.dev>
In-Reply-To: <460480.rc2525057761@nixpkgs.nixlore.dev>
References: <460480@nixpkgs.nixlore.dev> <460480.rc2525057761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460480#discussion_r2902412444
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysrepo/package.nix b/pkgs/by-name/sy/sysrepo/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ]
> +  ++ lib.optional (!enableExamples) "-DENABLE_EXAMPLES=OFF";
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };
> +
> +  meta = with lib; {

Done.
