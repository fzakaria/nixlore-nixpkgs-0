From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-{web-unwrapped,desktop}: 1.11.112 -> 1.12.0
Date: Tue, 23 Sep 2025 19:26:03 +0000
Message-ID: <445603.r3259326618@nixpkgs.nixlore.dev>
In-Reply-To: <445603@nixpkgs.nixlore.dev>
References: <445603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445603#pullrequestreview-3259326618
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on the icon fix. Let's also bump the electron version to 38 [like upstream](https://github.com/element-hq/element-desktop/blob/v1.12.0/package.json#L92).

EDIT: The icon does not get fixed by this change in my testing (wayland, sway, waybar).
