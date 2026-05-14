From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Thu, 14 May 2026 04:37:57 +0000
Message-ID: <516438.c4447573793@nixpkgs.nixlore.dev>
In-Reply-To: <516438@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#issuecomment-4447573793
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, we update `tantivy-go` (and other dependencies) in tandem with new `anytype` client releases (see [the update script](https://github.com/NixOS/nixpkgs/blob/fd255281e2c710f08ced79312bac0b88c8c2f8ba/pkgs/by-name/an/anytype/update.sh#L48)). Ideally, we would extend the update script, although I do not know how well do the app/cli releases align in practice. ping @Adda0 @kira-bruneau so you're in the loop.

 I don't think there's a guarantee that the expected tantivy-go version will always be consistent between `anytype-cli` & `anytype`. Though, it might still make sense to include `nix-update anytype-cli` in the update script to keep the updates in-sync, and assume the version that's required for the latest version of `anytype` will be compatible with the latest version of `anytype-cli`.
