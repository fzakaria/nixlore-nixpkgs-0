From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Thu, 18 Jun 2026 08:00:11 +0000
Message-ID: <532586.rc3434131229@nixpkgs.nixlore.dev>
In-Reply-To: <532586.rc3431796386@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.rc3431796386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3434131229
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sure/package.nix b/pkgs/by-name/su/sure/package.nix

edit: `.sure-version` expects the version without the `v`. I've just tested this and it seems to work. :+1: (I can access the dashboard and every setting). I'll extensively test this later today to see if I can find anything else that needs patching.
