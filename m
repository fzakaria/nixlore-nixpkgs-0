From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Thu, 29 Oct 2026 00:58:19 +0000
Message-ID: <528908.c6484882377@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-6484882377
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood NetworkManager is actually required for using the steam frame dongle with steam, so I have that as well. And while it uses wpa_supplicant in the back it doesn't actually load `wpa_supplicant.conf`. so if you use NetworkManager and nothing else, you would need to `iw reg set`
