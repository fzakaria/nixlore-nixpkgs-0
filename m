From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Tue, 16 Sep 2025 19:23:14 +0000
Message-ID: <440684.rc2353438804@nixpkgs.nixlore.dev>
In-Reply-To: <440684.rc2347176539@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.rc2347176539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2353438804
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"
> +  ];
> +
> +  env = {
> +    CGO_ENABLED = "1";
> +  };

Thanks for taking the time to double check with upstream, @M0streng0, very much appreciated! Glad to hear you come to the same conclusion that tests on darwin can be skipped for the time being.
