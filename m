From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.17 -> 2.1.19
Date: Mon, 26 Jan 2026 13:00:29 +0000
Message-ID: <483708.rc2727521325@nixpkgs.nixlore.dev>
In-Reply-To: <483708.patch.8d784d4d6b12@nixpkgs.nixlore.dev>
References: <483708@nixpkgs.nixlore.dev> <483708.patch.8d784d4d6b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483708#discussion_r2727521325
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix

substituteStream() in derivation claude-code-2.1.19-npm-deps: WARNING: pattern \#\!/bin/bash doesn't match anything in file 'cli.js'
