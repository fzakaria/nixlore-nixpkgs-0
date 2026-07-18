From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ttf-envy-code-r: fix source, use installFonts
Date: Sat, 18 Jul 2026 10:13:55 +0000
Message-ID: <539721.rc3608155326@nixpkgs.nixlore.dev>
In-Reply-To: <539721.patch.e058e6fc62f1@nixpkgs.nixlore.dev>
References: <539721@nixpkgs.nixlore.dev> <539721.patch.e058e6fc62f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539721#discussion_r3608155326
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttf-envy-code-r/package.nix b/pkgs/by-name/tt/ttf-envy-code-r/package.nix

Version attributes must start with a number, but as this PR fixes the font itself and was broken before, feel free to ping me on a follow-up.
