From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Wed, 30 Jul 2025 09:16:22 +0000
Message-ID: <429005.c3135479709@nixpkgs.nixlore.dev>
In-Reply-To: <429005@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#issuecomment-3135479709
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't seem to run the tests with `NIXPKGS_ALLOW_UNFREE=1 nix run .#windows.sdk.tests --impure`.

I can confirm this is an issue because this works: `NIXPKGS_ALLOW_UNFREE=1 nix run .#hello-unfree --impure`.
