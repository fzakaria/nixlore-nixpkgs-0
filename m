From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 09:04:38 +0000
Message-ID: <600240.rc4885522264@nixpkgs.nixlore.dev>
In-Reply-To: <600240.rc4878121126@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev> <600240.rc4878121126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4885522264
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
> @@ -0,0 +1,36 @@
> +{

@Guelakais i politely request you to watch your tone a bit. I want to get good software in and a resolvable disagreement in what quality means does not mean that there is fraud involved. 

So what do you expect to happen on the UX side when we run this package on a system that has nix but no systemd?

- if we bundle the app with systemd apps, then the app will run the systemd binaries (which can't work here either!), and they will error out saying something like "[error msg] no systemd backend found", which the app can only forward. might look cryptic.
- if we don't bundle the app with systemd, so it can't call them and errors out with "[error msg] no systemd binaries found. run this app on a linux systemd with systemd", potentially easier to understand.
