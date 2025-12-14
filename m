From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: init
Date: Sun, 14 Dec 2025 20:10:22 +0000
Message-ID: <470088.rc2617450917@nixpkgs.nixlore.dev>
In-Reply-To: <470088.patch.bd388e2d4968@nixpkgs.nixlore.dev>
References: <470088@nixpkgs.nixlore.dev> <470088.patch.bd388e2d4968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470088#discussion_r2617450917
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboredux/package.nix b/pkgs/by-name/ko/koboredux/package.nix

By using fetchItchIo we'd lose this part of the error message:

>  Alternatively, install the "koboredux-free" package, which replaces the proprietary assets with a placeholder theme.

An extraMessage parameter would be nice.
