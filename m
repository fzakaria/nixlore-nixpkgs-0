From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy/Procedure for additions to knownVulnerabilities with dependents
Date: Fri, 29 Aug 2025 23:00:58 +0000
Message-ID: <438361.c3238595724@nixpkgs.nixlore.dev>
In-Reply-To: <438361@nixpkgs.nixlore.dev>
References: <438361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438361#issuecomment-3238595724
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notifying maintainers is a good idea and we should definitely do it. Whether to block on a response depends on the scale of the impact and the severity of the issue. In this case, it’s a browser engine that had been EOL with no updates in four months; that’s pretty severe, and compared to how we’ve handled other browsers that go EOL or fall behind on updates, the marking was months overdue, so we would not have wanted to delay longer than it took to get the easy majority of the unnecessary dependencies dealt with.

@SuperSandro2000 Let’s *please* not relitigate the clear outcome of https://github.com/NixOS/nixpkgs/pull/351429 every time anything to do with `knownVulnerabilities` comes up. It after all has nothing to do with notifying package maintainers when a security warning is about to be added to their closures. In fact, the case that caused a maintainer to raise this issue, `libsForQt5.qtwebengine`, is still cached on `nixos-unstable` right now.
