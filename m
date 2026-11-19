From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 2026.10.2 -> 2026.11.0
Date: Thu, 19 Nov 2026 02:52:57 +0000
Message-ID: <590030.r5968623498@nixpkgs.nixlore.dev>
In-Reply-To: <590030@nixpkgs.nixlore.dev>
References: <590030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590030#pullrequestreview-5968623498
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to add paho-mqtt_2, we have paho-mqtt which is at version 2.2.0 already. You can also rip out the whole `python3Packages.python.override` thing, that won't be necessary anymore. And if you'd like you can go ahead and drop `paho-mqtt_1` again (it has already been dropped once in the past) since we don't have any other consumers for that library anymore.
