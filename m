From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] porn-vault: fix build with system zstd
Date: Wed, 11 Nov 2026 01:59:33 +0000
Message-ID: <586371.c6784767249@nixpkgs.nixlore.dev>
In-Reply-To: <586371@nixpkgs.nixlore.dev>
References: <586371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586371#issuecomment-6784767249
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default-crate-overrides.nix doesn't apply to buildRustPackage. but i see what happened here: https://github.com/NixOS/nixpkgs/pull/537108

if you find more of these, backlink to that PR: should help anyone watching that to merge these more easily.
