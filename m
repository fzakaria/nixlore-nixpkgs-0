From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Pin to GCC 14
Date: Tue, 13 Jan 2026 01:58:03 +0000
Message-ID: <479108.c3741421453@nixpkgs.nixlore.dev>
In-Reply-To: <479108@nixpkgs.nixlore.dev>
References: <479108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479108#issuecomment-3741421453
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the remaining list of packages that pull this in at all – and the fact that some of them are just via generic Python Qt bindings that it can probably be dropped from, and other distros like Arch have dropped the package – I think it might be time to finally drop this. It’s coming up on a year’s worth of Chromium CVEs now…
