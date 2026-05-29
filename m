From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: drop trailing slash from `profileDir`
Date: Fri, 29 May 2026 08:42:25 +0000
Message-ID: <525469.c4572715414@nixpkgs.nixlore.dev>
In-Reply-To: <525469@nixpkgs.nixlore.dev>
References: <525469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525469#issuecomment-4572715414
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find. Indeed, in every place where a path is appended a slash is already present, which looks natural to me. The only place where profileDir is used without any appended path is in `"--profile=${cfg.profileDir}"`. But it shouldn't cause any issues there. In short: LGTM :+1:
