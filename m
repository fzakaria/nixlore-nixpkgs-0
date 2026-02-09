From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 02:22:48 +0000
Message-ID: <482877.rc2780311698@nixpkgs.nixlore.dev>
In-Reply-To: <482877.r3770885505@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.r3770885505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780311698
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dart-source/zlib-not-found.patch b/pkgs/by-name/da/dart-source/zlib-not-found.patch
> @@ -0,0 +1,10 @@
> +--- ./runtime/bin/BUILD.gn.orig

I don't think it'll apply correctly if it ends in `.orig`.
