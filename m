From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-chickadee: ensure `chickadee` binary can resolve dynamic libaries via `LD_LIBARY_PATH`
Date: Sat, 10 Jan 2026 21:11:15 +0000
Message-ID: <478696.rc2678986634@nixpkgs.nixlore.dev>
In-Reply-To: <478696.patch.4e981782ed4e@nixpkgs.nixlore.dev>
References: <478696@nixpkgs.nixlore.dev> <478696.patch.4e981782ed4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478696#discussion_r2678986634
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-chickadee/package.nix b/pkgs/by-name/gu/guile-chickadee/package.nix

maybe I'm forgetting something trivial here, but since you're already using --prefix, isn't resupplying `GUILE_LOAD_COMPILED_PATH` superfluous?
