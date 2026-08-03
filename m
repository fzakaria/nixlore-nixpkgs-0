From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix: use mkDefault for default values
Date: Mon, 03 Aug 2026 16:45:24 +0000
Message-ID: <548858.rc3705978251@nixpkgs.nixlore.dev>
In-Reply-To: <548858.patch.250a6ff11d99@nixpkgs.nixlore.dev>
References: <548858@nixpkgs.nixlore.dev> <548858.patch.250a6ff11d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548858#discussion_r3705978251
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix

These lines are the ones causing your conflict. You can add `lib.mkDefault` here.
