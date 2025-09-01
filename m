From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zigbee2mqtt: evaluation failure
Date: Mon, 01 Sep 2025 18:33:15 +0000
Message-ID: <439276.c3243071439@nixpkgs.nixlore.dev>
In-Reply-To: <439276@nixpkgs.nixlore.dev>
References: <439276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439276#issuecomment-3243071439
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: Replace `services.zigbee2mqtt.settings.homeassistant = true` with `services.zigbee2mqtt.settings.homeassistant.enable = true`.

Oh, that's due to services.zigbee2mqtt.settings.homeassistant being changed in a user unfrendly way. It also confused me when upgrading my system, and I considered writing a bug, but didn't have enough energy.

This change happened in 1c6b721b62bc45f568e3f218aa0c1322e4d59739 ("nixos/zigbee2mqtt: Update homeassistant setting").
