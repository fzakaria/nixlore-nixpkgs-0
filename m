From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Thu, 03 Dec 2026 00:40:26 +0000
Message-ID: <548367.c7363457686@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#issuecomment-7363457686
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/element-hq/lk-jwt-service/pull/279 (unreleased), `LIVEKIT_FULL_ACCESS_HOMESERVERS` no longer exists and other variables are going to be required. At this rate this PR is going to be outdated before it merges.
I still think my approach is the more robust one. Since there has been no response from the author in two and a half months, I will polish my version and probably open an alternative PR tomorrow.
