From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Sun, 24 May 2026 18:40:47 +0000
Message-ID: <520174.c4529640241@nixpkgs.nixlore.dev>
In-Reply-To: <520174@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#issuecomment-4529640241
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Could you remove your blocking review? The file moves are required, since `lib/` isn’t allowed to depend on `pkgs/`, and the rebuilds are (unfortunately) ones that happen for all changes to `lib/` right now.
