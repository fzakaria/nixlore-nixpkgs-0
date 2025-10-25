From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imaginepp: init at 6.0.0
Date: Sat, 25 Oct 2025 01:27:08 +0000
Message-ID: <455181.rc2462332498@nixpkgs.nixlore.dev>
In-Reply-To: <455181.patch.efe01556ea68@nixpkgs.nixlore.dev>
References: <455181@nixpkgs.nixlore.dev> <455181.patch.efe01556ea68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455181#discussion_r2462332498
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imaginepp/package.nix b/pkgs/by-name/im/imaginepp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  postBuild = ''
> +    (cd Doc; doxygen)
> +  '';
> +
> +  meta = {
> +    description = "Imagine++ is a set of libraries developed at the Imagine group (http://imagine.enpc.fr). Initially designed for students and beginners, and though it is still easy enough for them, Imagine++ is now used daily by Imagine researchers.";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
