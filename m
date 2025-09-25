From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 25 Sep 2025 11:02:40 +0000
Message-ID: <427528.r3242057671@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#pullrequestreview-3242057671
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from my other comments the code and release notes entry look good to me. I've checked if the [official `wpa_supplicant.conf` documentation](https://git.w1.fi/cgit/hostap/plain/wpa_supplicant/wpa_supplicant.conf) contains any configuration for feature that might require more lenient sandboxing.

However, it's unfortunate the we need to patch `wpa_supplicant` to accomplish this. Have you looked into maybe upstreaming some of the changes?
