From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-logind: allow service reloads to apply new configuration
Date: Tue, 26 May 2026 06:31:41 +0000
Message-ID: <523985.c4541158798@nixpkgs.nixlore.dev>
In-Reply-To: <523985@nixpkgs.nixlore.dev>
References: <523985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523985#issuecomment-4541158798
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Are we sure these issues are still relevant? Or can we just delete all this workaround logic? The linked NEWS entry is 9 years old.
2. If it's still relevant, can we just set `reloadIfChanged` unconditionally? I think the odds that you actually need a logind restart instead of just a reload are pretty low.
