From: "alorans" <alorans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigscient: init at 0.17.0
Date: Sun, 04 Oct 2026 18:37:27 +0000
Message-ID: <570091.c5983137454@nixpkgs.nixlore.dev>
In-Reply-To: <570091@nixpkgs.nixlore.dev>
References: <570091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570091#issuecomment-5983137454
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I moved it into `pkgs/by-name`. Before, I was just trying to place the declarations next to ZLS, but this makes more sense.

I chose not to add the `zig.fetchDeps` pattern because it would pull in Tracy from the package's `build.zig.zon`, which isn't really necessary unless you're profiling.
