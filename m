From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Mon, 17 Aug 2026 20:46:37 +0000
Message-ID: <526161.c5320054563@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-5320054563
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fuse2` isn't part of the host systems on various distros anymore. AppImage not bundling fuse2 (instead expecting it is installed on the host) is an AppImage problem. Their whole exclude list (stuff they expect to be available on the host) is a giant nightmare and will explode any time anyone removes any outdated library. Yes, this will break stuff, but I'd argue that isn't our problem on a distro level.
