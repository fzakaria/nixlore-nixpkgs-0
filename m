From: "BaconCondensate" <BaconCondensate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Sun, 14 Sep 2025 13:39:20 +0000
Message-ID: <439075.c3289554657@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3289554657
X-GitHub-Login: BaconCondensate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a temporary opencv override for just monado would be fine, as a lack of 6DOF means that monado is pretty much broken for general use VR.  I am neutral on the revert, as it probably affects other project too and not just monado, so it could probably be another discussion depending on whether or not other projects broke
