From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 25 Sep 2025 11:44:37 +0000
Message-ID: <427528.c3333556856@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3333556856
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it's unfortunate the we need to patch wpa_supplicant to accomplish this. Have you looked into maybe upstreaming some of the changes?

I have not submitted a patch, but I'm planning on doing so. wpa_supplicant already supports running unprivileged, but only if built for Android..
