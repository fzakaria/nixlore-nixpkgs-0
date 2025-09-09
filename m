From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Tue, 09 Sep 2025 09:52:25 +0000
Message-ID: <441410.c3269865044@nixpkgs.nixlore.dev>
In-Reply-To: <441410@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410#issuecomment-3269865044
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that I found a weird case: if I use `psk_nixos_test2` for the external password name along side the original dummy password, the tests would fail because wpa_supplicant would fail to authenticate. Maybe this is worth investigating?
