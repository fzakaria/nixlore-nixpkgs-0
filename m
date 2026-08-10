From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: include darwin and BSD deps
Date: Mon, 10 Aug 2026 19:24:22 +0000
Message-ID: <498631.r4900233333@nixpkgs.nixlore.dev>
In-Reply-To: <498631@nixpkgs.nixlore.dev>
References: <498631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498631#pullrequestreview-4900233333
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm approving this just so we can finally get it merged but I'd just like it to be known that I am not a fan of shipping packages that are intentionally missing functionality for no good reason (see the [Debian KeePassXC debacle](https://github.com/keepassxreboot/keepassxc/issues/10725) for an example of this for a popular package on a popular distro; IIUC what you're suggesting we do with direwolf is an exact analog).

"Fewer dependencies" is not a good reason. If a dependency is large (like GTK), reducing closure size by a not insignificant amount _is_ a good reason and while I still don't agree with keeping it disabled by default I can at least accept that there is a logical reason for doing so. But avahi is _small_; if you're running a system where the difference between bringing avahi in and keeping it out matters, then you can set the option we provide and build it yourself. I wouldn't even be opposed to a `direwolfMinimal` package so we can provide prebuilt binaries.

I will be submitting a follow-up PR to move this back to the sensible default once this is merged.

Reviewed-by: Pandapip1 <Pandapip1@users.noreply.github.com>
