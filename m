From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.junit2html: 30.1.3 -> 31.1.3
Date: Mon, 08 Jun 2026 23:28:32 +0000
Message-ID: <520694.rc3376928787@nixpkgs.nixlore.dev>
In-Reply-To: <520694.rc3376839728@nixpkgs.nixlore.dev>
References: <520694@nixpkgs.nixlore.dev> <520694.rc3376839728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520694#discussion_r3376928787
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junit2html/default.nix b/pkgs/development/python-modules/junit2html/default.nix

Done. Converted the derivation to the `finalAttrs` pattern and switched the changelog to `${finalAttrs.src.tag}` so it tracks the actual fetched tag. Thanks for the review!
