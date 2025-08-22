From: "Thfvdb" <Thfvdb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_340: Add latest AUR patches
Date: Fri, 22 Aug 2025 20:53:56 +0000
Message-ID: <431576.c3215632297@nixpkgs.nixlore.dev>
In-Reply-To: <431576@nixpkgs.nixlore.dev>
References: <431576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431576#issuecomment-3215632297
X-GitHub-Login: Thfvdb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll close this for now. Turns out newer kernel versions take issue with the shared object files Nvidia supplies for its `libglx`. Maybe it's worthwhile to try to get X server to load Nvidia's `libglx` on Linux 6.6 as a start, so applications that depend on it don't crash, but that's a different issue.
