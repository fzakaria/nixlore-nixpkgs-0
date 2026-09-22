From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.jisho-kanji-stroke-order: init at 1.1.3
Date: Tue, 22 Sep 2026 15:44:46 +0000
Message-ID: <544612.rc4073541000@nixpkgs.nixlore.dev>
In-Reply-To: <544612.patch.3254cad473d7@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev> <544612.patch.3254cad473d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612#discussion_r4073541000
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanjivg/package.nix b/pkgs/by-name/ka/kanjivg/package.nix

Use `tag = "r${finalAttrs.version}";`, since this repo has tags available.
