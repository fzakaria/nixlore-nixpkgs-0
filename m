From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_29: init at 29.1.2
Date: Fri, 05 Dec 2025 19:47:28 +0000
Message-ID: <468198.c3618357818@nixpkgs.nixlore.dev>
In-Reply-To: <468198@nixpkgs.nixlore.dev>
References: <468198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468198#issuecomment-3618357818
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for contributing.

As small nitpicks, it would be better to split this pr into 2:

This PR for:
- `docker_29: init at 29.1.2` (per commit conventions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)
- `docker: docker_28 -> docker_29` or `docker: 28 -> 29` or similar to change the default version

A second PR to drop `docker_28` (drops are normally not backported into stable releases)
