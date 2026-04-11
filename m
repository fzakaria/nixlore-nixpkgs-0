From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logind: only enable if systemd-logind was built
Date: Sat, 11 Apr 2026 19:23:00 +0000
Message-ID: <508968.c4230036414@nixpkgs.nixlore.dev>
In-Reply-To: <508968@nixpkgs.nixlore.dev>
References: <508968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508968#issuecomment-4230036414
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nixosTets.login`. The test fails if `services.logind.enable = false` and succeeds with the new default value.
