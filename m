From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pfgw: init at 4.1.5
Date: Sat, 20 Dec 2025 08:19:17 +0000
Message-ID: <472590.c3677573681@nixpkgs.nixlore.dev>
In-Reply-To: <472590@nixpkgs.nixlore.dev>
References: <472590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472590#issuecomment-3677573681
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits from the maintainer should be included. The update script here is inadequate; existing tools should be fully utilized, and the code should be simple and flexible. Perhaps temporarily removing the update script would be better. Regarding nix files, such as how to use `substituteInPlace` and how to write `installPhase`, our documentation has some basic requirements; you should read `doc/stdenv/stdenv.chapter.md` document.
