From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: fix update.sh
Date: Sat, 23 Aug 2025 19:55:34 +0000
Message-ID: <436230.c3217304047@nixpkgs.nixlore.dev>
In-Reply-To: <436230@nixpkgs.nixlore.dev>
References: <436230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436230#issuecomment-3217304047
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the script should minimize dependencies as much as possible, since both methods achieve the same result

Honestly I agree with you. I think these scripts should be using `nix-hash` instead of the new `nix hash`, since the former wouldn't need the `nix-command` experimental feature and provides the same feature set.
