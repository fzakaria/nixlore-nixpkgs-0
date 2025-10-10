From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 10:18:13 +0000
Message-ID: <445447.c3389222687@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3389222687
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, this argument goes the other way; the people who introduce (needless) breaking changes seem to expect others to fix the fallout.

No, that's the wrong way to put this. Because by this reasoning "keeping the status quo" is desirable. But if we do that, we will soon not have an up-to-date package set anymore, but a heavily outdated one.

So the "default" should always be: We're updating stuff. And then go from there.

If you need higher stability guarantees, you should use the stable release, not unstable.

Edit:
Or put in shorter words:
- On unstable, if in doubt update.
- On stable, if in doubt keep it as is.
