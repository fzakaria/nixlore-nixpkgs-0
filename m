From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidwar: drop `-Werror` (gcc-16 fix)
Date: Tue, 29 Sep 2026 21:37:55 +0000
Message-ID: <568386.rc4138589422@nixpkgs.nixlore.dev>
In-Reply-To: <568386.rc4138451163@nixpkgs.nixlore.dev>
References: <568386@nixpkgs.nixlore.dev> <568386.rc4138451163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568386#discussion_r4138589422
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liquidwar/package.nix b/pkgs/by-name/li/liquidwar/package.nix

Sounds good. Switched to unconditional `-Wno-error`.
