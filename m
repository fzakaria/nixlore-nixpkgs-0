From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager-ssh: init at 1.4.2
Date: Thu, 27 Nov 2025 19:54:59 +0000
Message-ID: <465634.rc2569873175@nixpkgs.nixlore.dev>
In-Reply-To: <465634.r3516787063@nixpkgs.nixlore.dev>
References: <465634@nixpkgs.nixlore.dev> <465634.r3516787063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465634#discussion_r2569873175
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager-ssh/fix-paths.patch b/pkgs/by-name/ne/networkmanager-ssh/fix-paths.patch
> @@ -0,0 +1,33 @@
> [...]
> +--- source.orig/src/nm-ssh-service.c
> ++++ source/src/nm-ssh-service.c
> +@@ -755,6 +755,7 @@ static const char *
> + nm_find_ssh (void)
> + {
> + 	static const char *ssh_binary_paths[] = {
> ++		"/run/current-system/sw/bin/ssh",
> + 		"/usr/bin/ssh",

instead of this entire patch, i'd suggest just substituting ssh and sshpass executables
