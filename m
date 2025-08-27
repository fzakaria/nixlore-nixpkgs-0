From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaq: init passthru.tests
Date: Wed, 27 Aug 2025 14:40:59 +0000
Message-ID: <427899.c3228487701@nixpkgs.nixlore.dev>
In-Reply-To: <427899@nixpkgs.nixlore.dev>
References: <427899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427899#issuecomment-3228487701
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main idea is to use `exit 1` to cause the passthru to fail, and `touch $out` if everything passes

https://github.com/NixOS/nixpkgs/blob/7143ac6f59daa6d139b86db1fec0fd616512a2d7/pkgs/by-name/ni/nixfmt-tree/package.nix#L122
