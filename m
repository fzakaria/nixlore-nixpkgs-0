From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] finamp: fix pubcache hash
Date: Thu, 01 Jan 2026 09:06:48 +0000
Message-ID: <475626.c3703442815@nixpkgs.nixlore.dev>
In-Reply-To: <475626@nixpkgs.nixlore.dev>
References: <475626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475626#issuecomment-3703442815
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pubspec.lock` actually uses the commit hash. This might be because the git hash wasn't updated in time when a finamp version was updated. The script here can help update the git hash. https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/dart/fetch-git-hashes.py
