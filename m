From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Fri, 11 Sep 2026 20:08:05 +0000
Message-ID: <548689.c5640032011@nixpkgs.nixlore.dev>
In-Reply-To: <548689@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#issuecomment-5640032011
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is defining `section`, not `iniSection`, so searching for that won't give any other results. It is used in [nixos/modules/services/desktops/geoclue2.nix](https://github.com/NixOS/nixpkgs/pull/548689/changes#diff-baa8a52e693ad2787690e2e16f2780581b75da71a6764869aeb1fb00f013dee3):247.
