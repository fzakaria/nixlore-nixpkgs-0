From: "lostgoat" <lostgoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: firmware updater can not update steam controller (2026)
Date: Sun, 10 May 2026 01:43:29 +0000
Message-ID: <518150.c4414169880@nixpkgs.nixlore.dev>
In-Reply-To: <518150@nixpkgs.nixlore.dev>
References: <518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518150#issuecomment-4414169880
X-GitHub-Login: lostgoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’ve been taking a look at some of these reports on Nix and other distros. This is most likely caused by two missing bundled libraries: libhidapi-hidraw and libhidapi-libusb

As a workaround those libraries can be installed manually. A future steam update will correctly include them.
