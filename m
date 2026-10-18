From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 18 Oct 2026 01:51:10 +0000
Message-ID: <548367.c6244433088@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#issuecomment-6244433088
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I updated the package. The module is far from unusable without the PR, users can set `systemd.services.lk-jwt-service.environment.LIVEKIT_FULL_ACCESS_HOMESERVERS` to set the required config.

Ah, I didn't think of just adding it to the service, yeah.

> In the spirit of RFC42, declaring all config options here does not seem like a great idea. 

Apart from the secret keys being hardcoded, which yes I was planning to fix in a followup PR, isn't it a freeform set? Just like RFC42 wants?

Good catch about the `*` default, I forgot about the upstream change.
