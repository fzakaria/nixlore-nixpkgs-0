From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.versatile_thermostat: 9.3.3 -> 10.0.2
Date: Sun, 05 Jul 2026 07:43:24 +0000
Message-ID: <538043.c4885277386@nixpkgs.nixlore.dev>
In-Reply-To: <538043@nixpkgs.nixlore.dev>
References: <538043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538043#issuecomment-4885277386
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, reworked accordingly:

- split `vtherm-api` into its own `python314Packages.vtherm-api: init at 0.3.0` commit
- moved it to `pkgs/development/python-modules` and exposed it via `pkgs/top-level/python-packages.nix`
- switched the new package to `finalAttrs`
- set myself as maintainer instead of copying @PhilippWoelfel

`nixpkgs-review` now builds both affected attrs on x86_64-linux.

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
