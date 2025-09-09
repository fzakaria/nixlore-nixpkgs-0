From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Tue, 09 Sep 2025 11:29:21 +0000
Message-ID: <441410.c3270262910@nixpkgs.nixlore.dev>
In-Reply-To: <441410@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410#issuecomment-3270262910
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please stop posting these reports? nixpkgs-review is useless on a NixOS module change, it doesn't run any test.

> if I use psk_nixos_test for the external password name along side the original dummy password, the tests would fail because wpa_supplicant would fail to authenticate

The external password mechanism is far from well tested, it's likely you hit a bug.
You should report this upstream.
