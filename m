From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3.pkgs.{numpy: 2.3.5 -> 2.4.1, scipy: 1.16.3 -> 1.17.0}
Date: Sun, 25 Jan 2026 00:45:00 +0000
Message-ID: <477443.c3795769263@nixpkgs.nixlore.dev>
In-Reply-To: <477443@nixpkgs.nixlore.dev>
References: <477443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477443#issuecomment-3795769263
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke among other things numba
```
ERROR Missing dependencies:
	numpy<2.4,>=2.0.0rc1
```
