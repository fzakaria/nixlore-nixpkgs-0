From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior-tui: 0.26.6 -> 0.27.0
Date: Mon, 13 Apr 2026 19:01:01 +0000
Message-ID: <509650.rc3075171983@nixpkgs.nixlore.dev>
In-Reply-To: <509650.patch.e7c273a44a79@nixpkgs.nixlore.dev>
References: <509650@nixpkgs.nixlore.dev> <509650.patch.e7c273a44a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509650#discussion_r3075171983
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior-tui/package.nix b/pkgs/by-name/ta/taskwarrior-tui/package.nix
> @@ -7,24 +7,23 @@
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    # Because there's a test that requires terminal access
>    doCheck = false;
>  
>    postInstall = ''
> -    installManPage docs/taskwarrior-tui.1

Did you mean to remove this? Otherwise looks good
