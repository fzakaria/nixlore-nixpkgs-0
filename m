From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: use pathlib.Path where possible
Date: Mon, 18 Aug 2025 18:09:20 +0000
Message-ID: <434767.c3197923264@nixpkgs.nixlore.dev>
In-Reply-To: <434767@nixpkgs.nixlore.dev>
References: <434767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434767#issuecomment-3197923264
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of this change doesn't actually fix the bug it's supposed to fix, because it's now comparing relative paths to absolute ones
