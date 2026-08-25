From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-unrar: fix build error
Date: Tue, 25 Aug 2026 20:48:02 +0000
Message-ID: <556246.c5416567036@nixpkgs.nixlore.dev>
In-Reply-To: <556246@nixpkgs.nixlore.dev>
References: <556246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556246#issuecomment-5416567036
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, you still do `environment.systemPackages = [python3Packages.python-unrar ];` and etc.
only the `pname` changes, so the store path is:  `/nix/store/<hash>-python3.14-unrar-0.4`
instead of `/nix/store/<hash>-python3.14-python-unrar-0.4`

But I'm not sure if this is preferred over `dontCheckMetadata = true;`
