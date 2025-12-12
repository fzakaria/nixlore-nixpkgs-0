From: "theodorton" <theodorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Fri, 12 Dec 2025 14:13:59 +0000
Message-ID: <460313.c3646646844@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3646646844
X-GitHub-Login: theodorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mkdocs-swagger-ui-tag` seems to be a regression.

@GaetanLepage Are you sure? I don't think it's related to this change. I might be doing something wrong, but I'm unable to build it (`nix build .#python312Packages.mkdocs-swagger-ui-tag`) on `master`, base and/or tip of this branch.
