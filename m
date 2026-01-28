From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intune-portal: 1.2508.17-noble -> 1.2511.7-noble
Date: Wed, 28 Jan 2026 22:24:09 +0000
Message-ID: <465456.rc2738869208@nixpkgs.nixlore.dev>
In-Reply-To: <465456.patch.4ec4b0bb928d@nixpkgs.nixlore.dev>
References: <465456@nixpkgs.nixlore.dev> <465456.patch.4ec4b0bb928d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465456#discussion_r2738869208
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
> @@ -17,7 +17,6 @@
>    sqlite,
>    zlib,
>    systemd,
> -  msalsdk-dbusclient,

This mostly just a reminder to myself, but I think we can add an alias for `msalsdk-dbusclient` in a follow-up PR and remove the package.
