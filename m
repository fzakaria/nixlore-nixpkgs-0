From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: echo "setting up /etc..." into stderr
Date: Wed, 11 Feb 2026 11:11:28 +0000
Message-ID: <489216.c3883758258@nixpkgs.nixlore.dev>
In-Reply-To: <489216@nixpkgs.nixlore.dev>
References: <489216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489216#issuecomment-3883758258
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO I would prefer to not move this complexity to `nixos-rebuild-ng`. Let's make the system activation do the proper thing (that is, printing errors to stderr instead of stdout), and I think this PR is in the correct direction, but I can't comment too much about the system activation code since I am not familiar with it.
