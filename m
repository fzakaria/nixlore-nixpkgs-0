From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-later: remove
Date: Sun, 24 Aug 2025 20:03:29 +0000
Message-ID: <436531.rc2296788988@nixpkgs.nixlore.dev>
In-Reply-To: <436531.rc2296786685@nixpkgs.nixlore.dev>
References: <436531@nixpkgs.nixlore.dev> <436531.rc2296786685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436531#discussion_r2296788988
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -436,6 +436,7 @@ mapAliases {
>    animeko = throw "'animeko' has been removed since it is unmaintained"; # Added 2025-08-20
>    ansible_2_14 = throw "Ansible 2.14 goes end of life in 2024/05 and can't be supported throughout the 24.05 release cycle"; # Added 2024-04-11
>    ansible_2_15 = throw "Ansible 2.15 goes end of life in 2024/11 and can't be supported throughout the 24.11 release cycle"; # Added 2024-11-08
> +  ansible-later = throw "ansible-later has been discontinued. The author recommends switching to ansible-lint";

Added :+1:
