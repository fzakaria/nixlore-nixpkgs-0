From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 18 Oct 2026 01:15:03 +0000
Message-ID: <548367.r5560899792@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#pullrequestreview-5560899792
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I updated the package. The module is far from unusable without the PR, users can set `systemd.services.lk-jwt-service.environment.LIVEKIT_FULL_ACCESS_HOMESERVERS` to set the required config.
In the spirit of RFC42, declaring all config options here does not seem like a great idea. The module should provide a way to set arbitrary environment variables as that is the config format the service uses for better or worse, and provide helpers for secret values that should be specified out of the config (i.e., the credential stuff).
