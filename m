From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.14.2 -> 0.14.3
Date: Thu, 23 Apr 2026 17:40:56 +0000
Message-ID: <512608.c4306516837@nixpkgs.nixlore.dev>
In-Reply-To: <512608@nixpkgs.nixlore.dev>
References: <512608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512608#issuecomment-4306516837
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should mark it as broken on that architecture for now, or what, since I'm not sure I'll be able to fix the issue with the trying to build it via nix + mitmcache (mitmcache seemed to try to use a different JVM version, and I believe sticking my own gradle version thing there would be a bad practice.)
