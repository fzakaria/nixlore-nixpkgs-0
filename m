From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vunnel: 0.63.1 -> 0.64.0
Date: Wed, 30 Sep 2026 11:28:11 +0000
Message-ID: <568576.rc4144051352@nixpkgs.nixlore.dev>
In-Reply-To: <568576.rc4144035134@nixpkgs.nixlore.dev>
References: <568576@nixpkgs.nixlore.dev> <568576.rc4144035134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568576#discussion_r4144051352
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix

This fixes the darwin build failure. It seems like we don't need to skip any tests, as the previously failing tests succeed when local networking is enabled.
