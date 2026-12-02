From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 2.14.3 -> 2.14.4
Date: Wed, 02 Dec 2026 10:05:37 +0000
Message-ID: <596482.c7341950529@nixpkgs.nixlore.dev>
In-Reply-To: <596482@nixpkgs.nixlore.dev>
References: <596482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596482#issuecomment-7341950529
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built locally with nix-build -A zigbee2mqtt and verified ./result/bin/zigbee2mqtt starts cleanly with a temporary ZIGBEE2MQTT_DATA directory.

There is a passthru test for that precise reason. Also, it feels like you put this change through an LLM, when `nix-update --build --test --commit zigbee2mqtt` would have been sufficient to create and test the change.
