From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Thu, 13 Nov 2025 17:03:47 +0000
Message-ID: <460330.rc2524256959@nixpkgs.nixlore.dev>
In-Reply-To: <460330.rc2520303434@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev> <460330.rc2520303434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#discussion_r2524256959
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix

It also seems that now the generated completions seem to take precedence over the built-in ones, which are usually better if both are available (check for example `man` or `git`). Not sure if related, but "the files in $CMAKE_INSTALL_PREFIX/share/fish will not be used anymore" sounds like it may be relevant.
