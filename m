From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-solarized-gtk-theme: reinit at 20230408
Date: Wed, 30 Sep 2026 17:42:01 +0000
Message-ID: <568405.c5916533264@nixpkgs.nixlore.dev>
In-Reply-To: <568405@nixpkgs.nixlore.dev>
References: <568405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568405#issuecomment-5916533264
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied the follow-ups: `stdenvNoCC`, `dontConfigure`, `platforms.all` and `nix-update-script`. Also removed `src/gtk-2.0` in `postPatch`, because the preprocess step was generating its gtkrc once per colour variant.
