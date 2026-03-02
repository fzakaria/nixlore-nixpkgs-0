From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: Ensure that liblastlog is linked with libpam
Date: Mon, 02 Mar 2026 12:28:36 +0000
Message-ID: <495347.c3984093879@nixpkgs.nixlore.dev>
In-Reply-To: <495347@nixpkgs.nixlore.dev>
References: <495347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495347#issuecomment-3984093879
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep this fixes the problem. `nix-build -A nixosTests.pam-lastlog` fails without this patch but succeeds with it
