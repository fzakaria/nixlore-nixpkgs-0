From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: add option to pass additional configuration files
Date: Fri, 29 Aug 2025 05:54:42 +0000
Message-ID: <437247.c3235812870@nixpkgs.nixlore.dev>
In-Reply-To: <437247@nixpkgs.nixlore.dev>
References: <437247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437247#issuecomment-3235812870
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having looked at wpa_supplicant's code.. it would probably be possible to patch it to support more than two config files but this seems like a much bigger maintenance burden than just concatenating files together in this module
