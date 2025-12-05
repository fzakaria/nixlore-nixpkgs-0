From: "HarryPeach" <HarryPeach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_29: init at 29.1.2
Date: Fri, 05 Dec 2025 21:13:22 +0000
Message-ID: <468198.c3618620806@nixpkgs.nixlore.dev>
In-Reply-To: <468198@nixpkgs.nixlore.dev>
References: <468198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468198#issuecomment-3618620806
X-GitHub-Login: HarryPeach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for contributing.
> 
> As small nitpicks, it would be better to split this pr into 2:
> 
> This PR for:
> 
> * `docker_29: init at 29.1.2` (per commit conventions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)
> * `docker: docker_28 -> docker_29` or `docker: 28 -> 29` or similar to change the default version
> 
> A second PR to drop `docker_28` (drops are normally not backported into stable releases)

Just so I'm clear you mean

- Add 29 and alias docker_28 to use docker_29 in this one
- Remove docker_28 entirely in a separate PR

?

Also, is it required to rename/squash the commits to match the commit naming you mention or will this whole PR be squashed?
