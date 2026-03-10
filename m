From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/docker-rootless.nix: Docker fails to start in rootless mode
Date: Tue, 10 Mar 2026 21:16:37 +0000
Message-ID: <498639.c4034533332@nixpkgs.nixlore.dev>
In-Reply-To: <498639@nixpkgs.nixlore.dev>
References: <498639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498639#issuecomment-4034533332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdm-greeter is not marked as system user. Try doing that https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/display-managers/gdm.nix#L191-L197

or maybe try allocating a subuid range https://search.nixos.org/options?channel=unstable&query=subuid&show=users.extraUsers.%3Cname%3E.subUidRanges
