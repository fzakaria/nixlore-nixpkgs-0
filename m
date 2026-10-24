From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.rshim-user-space: fix build
Date: Sat, 24 Oct 2026 04:38:43 +0000
Message-ID: <575373.c6379950831@nixpkgs.nixlore.dev>
In-Reply-To: <575373@nixpkgs.nixlore.dev>
References: <575373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575373#issuecomment-6379950831
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. Applied `fetchpatch` unconditionally; move `systemd`to the end of `makeBinPath` list.
