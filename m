From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Thu, 20 Aug 2026 14:18:04 +0000
Message-ID: <530025.r4983712745@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#pullrequestreview-4983712745
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Woops, missed something big: in `pkgs/top-level/all-packages.nix` can you change the `netbox` alias to point to `netbox_4_6`? Without it I can't build the plugins, since they refer to it.
