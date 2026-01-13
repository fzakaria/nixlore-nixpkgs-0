From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Pin to GCC 14
Date: Tue, 13 Jan 2026 10:01:20 +0000
Message-ID: <479108.c3743391848@nixpkgs.nixlore.dev>
In-Reply-To: <479108@nixpkgs.nixlore.dev>
References: <479108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479108#issuecomment-3743391848
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the remaining list of packages that pull this in at all – and the fact that some of them are just via generic Python Qt bindings that it can probably be dropped from, and other distros like Arch have dropped the package – I think it might be time to finally drop this. It’s coming up on a year’s worth of Chromium CVEs now…

Can we get the list of packages that this would break first? (I know I have at least one package that depends on qt5.qtwebengine on my systems -- I'm not happy about it, but I'd be even less happy if I cannot use the software at all.)
