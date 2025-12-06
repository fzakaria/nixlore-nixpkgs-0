From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: Use `-q` option to decrease verbosity
Date: Sat, 06 Dec 2025 14:08:19 +0000
Message-ID: <468229.c3620438019@nixpkgs.nixlore.dev>
In-Reply-To: <468229@nixpkgs.nixlore.dev>
References: <468229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468229#issuecomment-3620438019
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the man-db cache is part of the NixOS system closure (not a standalone package) and that `nixos-rebuild` is already extremely verbose with little to no control over this. This change would make sense if we had the ability to hide the logs, until then I would try to not make things worse.
