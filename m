From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{16,17}Packages.age: 1.5.0-rc0 -> 1.6.0-rc0
Date: Sun, 12 Oct 2025 20:48:15 +0000
Message-ID: <451417.c3395338141@nixpkgs.nixlore.dev>
In-Reply-To: <451417@nixpkgs.nixlore.dev>
References: <451417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451417#issuecomment-3395338141
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The correct approach would probably be to not even expose this package in postgresql18Packages as it is currently not supported for that Postgres version.

Fair.
But even in that case, just giving setting the hash to `null` seems pretty hacky (this instantiates a derivation that isn't a fixed output derivation btw).
