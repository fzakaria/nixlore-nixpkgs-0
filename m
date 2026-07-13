From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.vtherm-api: don't propagate home-assistant
Date: Mon, 13 Jul 2026 04:27:30 +0000
Message-ID: <541211.c4954433220@nixpkgs.nixlore.dev>
In-Reply-To: <541211@nixpkgs.nixlore.dev>
References: <541211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541211#issuecomment-4954433220
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed by matching the interpreter guard used by `homeassistant-stubs`. Python 3.15 is now rejected, Python 3.14 passes all 66 tests, and an end-to-end NixOS VM starts Home Assistant and loads `versatile_thermostat` successfully without propagating Home Assistant from `vtherm-api`.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
