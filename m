From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd,wpa_supplicant: 2.11 -> 2.12
Date: Tue, 08 Sep 2026 05:55:39 +0000
Message-ID: <561106.c5580010853@nixpkgs.nixlore.dev>
In-Reply-To: <561106@nixpkgs.nixlore.dev>
References: <561106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561106#issuecomment-5580010853
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with

- [x] `nixosTests.wpa_supplicant` ✓
- [x] `nixosTests.kismet` ✓
- [x] `nixosTests.networking.networkmanager` ✓

All tests are passing, but we should look into the changes regarding the hostap configuration.

EDIT: `wpa_gui` is working correctly.

EDIT 2: The changes on transmission rates mentioned in the log (commit f7be1b5385) shouldn't affect the NixOS module.
