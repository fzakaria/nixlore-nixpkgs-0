From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 15:41:50 +0000
Message-ID: <535285.c4971076950@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4971076950
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue worth noting with this is that if you use this as a remote builder from a device builder instance with a different version of ESPHome, it will end up trying to install the corresponding version of ESPHome in the platformio virtualenv, which is missing all of the Nix-specific patches.

Not sure if it's worth trying to patch this behaviour in this PR, just something to be aware of I guess?
