From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Mon, 20 Jul 2026 20:21:49 +0000
Message-ID: <543611.c5026906260@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5026906260
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of research, I think gamemode still works despite this, so I guess it's fine to leave it like this. But adding gamemode to the PATH of the wrapper, or adding the library path by setting LD_LIBRARY_PATH through the wrapper would probably fix the error message.
