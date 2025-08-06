From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] Backport Nvidia driver updates for CVE-2025-23286
Date: Wed, 06 Aug 2025 11:16:10 +0000
Message-ID: <429436.c3159734215@nixpkgs.nixlore.dev>
In-Reply-To: <429436@nixpkgs.nixlore.dev>
References: <429436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429436#issuecomment-3159734215
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kiskae the changes look good. How do you explain though the build failures on certain specific linux variants?

Pretty sure those kernels themselves just failed to build. Especially since the 5.10 hardened kernel did successfully build and the linux-libre builds are also broken on unstable
