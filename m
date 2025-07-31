From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: crash (segfault) at launch on nixos-unstable `17f6bd1`
Date: Thu, 31 Jul 2025 03:03:14 +0000
Message-ID: <429271.c3138409959@nixpkgs.nixlore.dev>
In-Reply-To: <429271@nixpkgs.nixlore.dev>
References: <429271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429271#issuecomment-3138409959
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also running into this issue, was in the middle of bisecting when I found this report, which is great, and way more than I could've done. I will say that Hyprland definitely seems to be crashing around PCI stuff. I had a bit of time so I look at commits that might be problematic, but please do your own thing, I have no idea what I'm doing

The PR: https://github.com/NixOS/nixpkgs/pull/425387

The commits:

* https://github.com/NixOS/nixpkgs/pull/425387/commits/650c5fc6f1dbf982e027bfcf8d8ad642fd9cfafe
* https://github.com/NixOS/nixpkgs/pull/425387/commits/bf3555dd3feea0ad092217370e4db0dd6c9e6253
* https://github.com/NixOS/nixpkgs/pull/425387/commits/27063df46af3631e094d9ec5dcf3f3af28de82a6
