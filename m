From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 22:11:08 +0000
Message-ID: <495625.rc2869885271@nixpkgs.nixlore.dev>
In-Reply-To: <495625.patch.a0f0e1fc70de@nixpkgs.nixlore.dev>
References: <495625@nixpkgs.nixlore.dev> <495625.patch.a0f0e1fc70de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625#discussion_r2869885271
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
> @@ -0,0 +1,65 @@
> +{ stdenv

It seems that you are using the old one of our previous formatting convention. Can you run `nixfmt-tree` on this file?
