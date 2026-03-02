From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] corretto: use same build flags as openjdk & update corretto11
Date: Mon, 02 Mar 2026 08:10:53 +0000
Message-ID: <495733.rc2871065595@nixpkgs.nixlore.dev>
In-Reply-To: <495733.patch.2b623d0085a5@nixpkgs.nixlore.dev>
References: <495733@nixpkgs.nixlore.dev> <495733.patch.2b623d0085a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495733#discussion_r2871065595
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix

Ensure that the PR does not try to build on macOS which has never been [supported](https://github.com/NixOS/nixpkgs/pull/290808).
