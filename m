From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Fri, 23 Oct 2026 18:21:59 +0000
Message-ID: <577286.c6371819986@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6371819986
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#565315 landed, so instead of marking darwin as bad I switched to `fetcherVersion = 5`; the pnpmDeps hash should now be the same on macOS. I also bumped to 2.1.6, which fixes certificate trust issues and blocks external images in messages.
