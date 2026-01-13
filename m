From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Pin to GCC 14
Date: Tue, 13 Jan 2026 17:54:27 +0000
Message-ID: <479108.c3745646209@nixpkgs.nixlore.dev>
In-Reply-To: <479108@nixpkgs.nixlore.dev>
References: <479108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479108#issuecomment-3745646209
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WhatsApp has a web client, right? I can’t really recommend using what looks like a project that has been unmaintained for over a year using an unmaintained Chromium fork with a year’s worth of exploits unfixed, especially one that processes untrusted content (messaging platforms are often vectors for exploits). https://wiki.archlinux.org/title/WhatsApp suggests there are many potential alternatives.

We certainly can’t maintain Qt 5 WebEngine (and Qt 5 in general) indefinitely for it, since it doesn’t look likely that upstream will ever move off it. Of course you can always use it from an old Nixpkgs commit, if you accept the risk; it’s unlikely any other vulnerabilities and issues that pile up in its dependency tree will be worse than what’s already there.
