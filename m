From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] home-assistant: 2026.9.0 -> 2026.9.1
Date: Sun, 06 Sep 2026 22:27:26 +0000
Message-ID: <560380.c5562620693@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380#issuecomment-5562620693
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been investigating the failures. Here's what I've got so far:
- `home-assistant-custom-components.ecoflow_ble`
  - https://github.com/rabits/ha-ef-ble/issues/494
- `home-assistant-custom-components.moonraker`
  - https://github.com/marcolivierarsenault/moonraker-home-assistant/issues/789
- `home-assistant-custom-components.pirate-weather`
  - Fixed, but not yet released: https://github.com/Pirate-Weather/pirate-weather-ha/pull/624
- `tests.home-assistant-components.aws_s3`
- `tests.home-assistant-components.cloudflare_r2`
- `tests.home-assistant-components.idrive_e2`
  - Fixed by https://github.com/NixOS/nixpkgs/pull/547241
- `tests.home-assistant-components.imap`
  - Broken by https://github.com/python/cpython/commit/600e86490fddf4732e8b993058ca011cc6387464
  - https://github.com/iroco-co/aioimaplib/issues/137
- `tests.home-assistant-components.imou`
  - Fixed, but not yet released: https://github.com/home-assistant/core/commit/0a8ac8ab5af7d5912caf86a2202150526b430e6e
- `tests.home-assistant-components.smtp`
  - Fixed, but not yet released: https://github.com/home-assistant/core/commit/48ccfc09c11a4273b8b4eaa910a2220a4bb4a345
- `tests.home-assistant-components.sofar`
  - Fixed, but not yet released: https://github.com/home-assistant/core/pull/181221
