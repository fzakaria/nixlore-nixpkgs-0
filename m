From: "WOnder93" <WOnder93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] python3Packages.udsoncan: init at 1.26.1
Date: Wed, 12 Aug 2026 13:31:16 +0000
Message-ID: <551580.c5267491350@nixpkgs.nixlore.dev>
In-Reply-To: <551580@nixpkgs.nixlore.dev>
References: <551580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551580#issuecomment-5267491350
X-GitHub-Login: WOnder93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... it seems that some tests that set up a server on localhost are failing. Is that what the `__darwinAllowLocalNetworking = true;` that I saw in some other Python modules is for?
