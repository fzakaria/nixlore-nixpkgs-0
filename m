From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: add option to pass additional configuration files
Date: Sat, 13 Sep 2025 12:55:06 +0000
Message-ID: <437247.c3288321155@nixpkgs.nixlore.dev>
In-Reply-To: <437247@nixpkgs.nixlore.dev>
References: <437247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437247#issuecomment-3288321155
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  seems like a much bigger maintenance burden than just concatenating files together in this module

Nah, upstream will probably be ok with this patch, while merging files from NixOS is awkward and this module is already way too complex than it should be.
