From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] electron-source.electron_42: remove, electron_42-bin: mark as insecure
Date: Tue, 03 Nov 2026 01:06:22 +0000
Message-ID: <581175.c6592645275@nixpkgs.nixlore.dev>
In-Reply-To: <581175@nixpkgs.nixlore.dev>
References: <581175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581175#issuecomment-6592645275
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to get tagged on these for consuming packages? I maintain `podman-desktop` and generally prefer not to bump stable versions, but once in a while the package gets eval-broken by these "mark as insecure" PRs. I don't question the wisdom of these (I think they are valuable), but having at least some (day?) heads-up from electron maintainers before merging these would avoid some unnecessary eval failures for users.
