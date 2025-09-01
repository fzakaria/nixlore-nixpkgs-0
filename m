From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Mon, 01 Sep 2025 19:35:21 +0000
Message-ID: <439122.c3243150899@nixpkgs.nixlore.dev>
In-Reply-To: <439122@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#issuecomment-3243150899
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good change! One thing consumers can always do is depend on `util-linuxMinimal` if you don't want systemd or other "bloat" at all.
