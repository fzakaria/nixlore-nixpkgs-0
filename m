From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Wed, 27 May 2026 19:36:59 +0000
Message-ID: <512735.c4558036687@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4558036687
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in nixpkgs-unstable according to https://nixpk.gs/pr-tracker.html?pr=512735, but in my PR with updated nixpkgs downloading crates still fails with 403: https://github.com/chatmail/core/pull/8272

EDIT: this is likely a problem with https://github.com/nix-community/naersk using `fetchurl` directly.
