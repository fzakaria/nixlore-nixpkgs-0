From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 155.0.8059.84 -> 156.0.8078.47
Date: Fri, 23 Oct 2026 19:18:22 +0000
Message-ID: <576960.c6372852780@nixpkgs.nixlore.dev>
In-Reply-To: <576960@nixpkgs.nixlore.dev>
References: <576960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6372852780
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for implementing the hotfix. I believe it can be reverted again now that the two affected tarballs are on cache.nixos.org. Note that this does technically also effect electron_45, but there is 1) no init PR for to that version yet and 2) it will just use the same store path that is now on cache.nixos.org.

I'll continue to keep an eye on the upstream issue I filled for any updates.
