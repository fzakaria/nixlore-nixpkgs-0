From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "build-support/vm: enable structuredAttrs for runInLinuxVM"
Date: Fri, 24 Apr 2026 09:31:51 +0000
Message-ID: <505929.c4312106824@nixpkgs.nixlore.dev>
In-Reply-To: <505929@nixpkgs.nixlore.dev>
References: <505929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505929#issuecomment-4312106824
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I've had little time for nixpkgs lately and I was under the mistaken impression that this had already been merged pre-emptively to mitigate the breakage.

I have have tentative fix at https://github.com/NixOS/nixpkgs/pull/513033 , but I expect that similar breakage needs to be fixed for RPMs as well, so I'm testing that at the moment.
