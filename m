From: "jalr" <jalr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 2026.10.2 -> 2026.11.0
Date: Thu, 19 Nov 2026 10:22:30 +0000
Message-ID: <590030.c7006335577@nixpkgs.nixlore.dev>
In-Reply-To: <590030@nixpkgs.nixlore.dev>
References: <590030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590030#issuecomment-7006335577
X-GitHub-Login: jalr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR based on the review:

- Dropped the new `paho-mqtt_2` package and use the existing `paho-mqtt` (2.2.0) instead.
- Removed the `python3Packages.python.override` from esphome.
- Dropped `paho-mqtt_1` (with a `throw` alias in `python-aliases.nix`), as it has no consumers left.

Thanks @thanegill and @hesiod for the review!
