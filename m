From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: support for linux-aarch64 and Darwin platforms
Date: Sat, 11 Oct 2025 20:46:27 +0000
Message-ID: <451064.c3393648478@nixpkgs.nixlore.dev>
In-Reply-To: <451064@nixpkgs.nixlore.dev>
References: <451064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451064#issuecomment-3393648478
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is as well the error “only HFS file systems are supported,” which means undmg tried to mount the DMG, but the Linux CI runner can't mount HFS (macOS filesystem).
However, I think this is expected on Linux CI -- normally it should build properly on Mac systems.
