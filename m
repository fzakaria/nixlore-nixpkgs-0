From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.18.0 -> 1.18.1
Date: Tue, 11 Aug 2026 14:28:36 +0000
Message-ID: <551494.c5254516480@nixpkgs.nixlore.dev>
In-Reply-To: <551494@nixpkgs.nixlore.dev>
References: <551494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551494#issuecomment-5254516480
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If vendored patch is not used then the patch file should be removed. 

~~I can see the PR commit https://github.com/flatpak/flatpak/commit/d82c247cdecb036d60e417067db3fd2d65eddf7a is contained only by 1.19.0 (at the moment). so PR should update to 1.19.0 or should not drop patch. (maybe backported to 1.18.1?, not sure).~~ I can see it is applied to 1.18.1 from the changelog. and 1.19.0 is pre-release so may not be desirable.
