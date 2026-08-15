From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libusb1 as a dependency to platformio's chroot
Date: Sat, 15 Aug 2026 13:55:25 +0000
Message-ID: <493365.rc3789492477@nixpkgs.nixlore.dev>
In-Reply-To: <493365.rc3786576388@nixpkgs.nixlore.dev>
References: <493365@nixpkgs.nixlore.dev> <493365.rc3786576388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493365#discussion_r3789492477
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformio-chrootenv/package.nix b/pkgs/by-name/pl/platformio-chrootenv/package.nix

We usually don't add entries there without adding them to some package or module in the same go, trying to keep the list tidy. When someone stops maintaining their last item, their entry is usually removed from the list as well. It's up to you whether you'd like to maintain platformio of course :)
