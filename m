From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpaw: mark as broken on aarch64-darwin
Date: Tue, 02 Sep 2025 23:57:57 +0000
Message-ID: <438998.c3247178409@nixpkgs.nixlore.dev>
In-Reply-To: <438998@nixpkgs.nixlore.dev>
References: <438998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438998#issuecomment-3247178409
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce I suspect the fix is to use `${lib.getDev libxc}/include` for the include path, `lib.getLib` for the library path, etc. instead of constructing paths by appending.
