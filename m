From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.crowdsec: Cannot enable local api
Date: Mon, 10 Nov 2025 10:54:27 +0000
Message-ID: <459224.c3510842892@nixpkgs.nixlore.dev>
In-Reply-To: <459224@nixpkgs.nixlore.dev>
References: <459224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459224#issuecomment-3510842892
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if [ ! ${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.capi.credentialsFile}" ]; then

ooof yes, thank you for the catch!
