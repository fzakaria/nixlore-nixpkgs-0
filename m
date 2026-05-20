From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Wed, 20 May 2026 19:46:38 +0000
Message-ID: <522341.c4502045256@nixpkgs.nixlore.dev>
In-Reply-To: <522341@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#issuecomment-4502045256
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failing for the merge commit is expected because there was a regression in systemd in the latest staging cycle. This was discussed in the staging and NixOS systemd matrix rooms.

The failure for `aarch64-linux` is because GHA only supports running NixOS tests on `x86_64-linux` :grin:
