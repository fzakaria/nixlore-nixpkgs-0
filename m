From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Thu, 06 Nov 2025 21:21:38 +0000
Message-ID: <458241.r3430612910@nixpkgs.nixlore.dev>
In-Reply-To: <458241@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#pullrequestreview-3430612910
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunate that we need to pin `python-websocket` here... But if it is our only choice, then let's do it.

Is the package failing to build without it? Any issue upstream discussing supporting a more recent version?

Also, your first and third commit messages are missing the `python3Packages.curl-cffi: ` prefix.
