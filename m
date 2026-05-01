From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: Hangs with all plugins failing to load on nixpkgs unstable
Date: Fri, 01 May 2026 15:29:43 +0000
Message-ID: <506354.c4360059675@nixpkgs.nixlore.dev>
In-Reply-To: <506354@nixpkgs.nixlore.dev>
References: <506354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506354#issuecomment-4360059675
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry guys for not responding sooner! I have opened a fix PR: https://github.com/NixOS/nixpkgs/pull/515504
I plan on merging it soon. But please do leave a review if you have the time.

Do note that electron_39 will be EOL pretty soon, so you'll need to enable installing insecure packages to use it after we mark it EOL inside nixpkgs.
https://endoflife.date/electron
