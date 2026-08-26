From: "AlexBSoD" <AlexBSoD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: mark as an IBus engine, fix the udev rule; 0.3.4 -> 0.3.20
Date: Wed, 26 Aug 2026 15:32:35 +0000
Message-ID: <552644.c5427532658@nixpkgs.nixlore.dev>
In-Reply-To: <552644@nixpkgs.nixlore.dev>
References: <552644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552644#issuecomment-5427532658
X-GitHub-Login: AlexBSoD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto master and refreshed: bump is now 0.3.4 -> 0.3.20, plus a third commit fixing the udev rule (missing v2 marker and the Bluetooth match, so the app reports the rules as not installed and BLE keyboards get no access).

@geekiot-hub could you take a look? The module is currently unusable — `programs.entropy.enable = true` aborts the eval on master.
