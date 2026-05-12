From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Tue, 12 May 2026 18:25:56 +0000
Message-ID: <516438.r4275081079@nixpkgs.nixlore.dev>
In-Reply-To: <516438@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#pullrequestreview-4275081079
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Managed to connect to my selfhosted instance, and `aarch64-linux` also builds fine.

Two notes:
-  Currently, we update `tantivy-go` (and other dependencies) in tandem with new `anytype` client releases (see [the update script](https://github.com/NixOS/nixpkgs/blob/fd255281e2c710f08ced79312bac0b88c8c2f8ba/pkgs/by-name/an/anytype/update.sh#L48)). Ideally, we would extend the update script, although I do not know how well do the app/cli releases align in practice. ping @Adda0 @kira-bruneau so you're in the loop
- I see there's no maintainer for the package. I don't think we want to add new packages with ambiguous maintenance status. Would you be willing to add yourself as a maintainer?
