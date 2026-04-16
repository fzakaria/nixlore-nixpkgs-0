From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] Nextcloud updates (32.0.8, 33.0.2)
Date: Thu, 16 Apr 2026 06:32:28 +0000
Message-ID: <507220.c4257827520@nixpkgs.nixlore.dev>
In-Reply-To: <507220@nixpkgs.nixlore.dev>
References: <507220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507220#issuecomment-4257827520
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This included a broken definition of a new package oidc because it wasn't added to `pkgs/servers/nextcloud/packages/nextcloud-apps.json`.

See #503776
