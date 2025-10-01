From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Wed, 01 Oct 2025 15:27:07 +0000
Message-ID: <435082.c3356964909@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3356964909
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we specifically excluded everything that was already used in Nixpkgs from being moved to variants so that we could disable variant use in Nixpkgs.  That's why e.g. pkgsStatic is still in stage.nix.
