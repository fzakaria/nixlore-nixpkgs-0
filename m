From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Sun, 02 Aug 2026 22:14:05 +0000
Message-ID: <532540.c5160591507@nixpkgs.nixlore.dev>
In-Reply-To: <532540@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#issuecomment-5160591507
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW there are merge conflicts again. I'd recommend removing the changelog entry to avoid those

I think the line is required for new modules. It keeps happening because the entry at the end of the list, I'll move it to a random spot this time around, following this advice
```nix
<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
```
