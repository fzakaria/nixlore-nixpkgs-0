From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: save attrset lookups in highly used functions
Date: Fri, 15 May 2026 02:16:41 +0000
Message-ID: <520296.c4456308472@nixpkgs.nixlore.dev>
In-Reply-To: <520296@nixpkgs.nixlore.dev>
References: <520296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520296#issuecomment-4456308472
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn’t we inherit these at the top of the file, renamed if necessary, to save an env?
