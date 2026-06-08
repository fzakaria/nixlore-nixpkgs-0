From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Mon, 08 Jun 2026 00:59:50 +0000
Message-ID: <528908.c4644674300@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-4644674300
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> clients automatically discover the country code from the AP

wdym (like how will the device be able to know the country code if it can't even see the AP, because the frequency band is disabled)? i don't think this is true for all cards? I have one MT7922 and I can't use 6Ghz frequencies without setting `iw reg set GB`.
