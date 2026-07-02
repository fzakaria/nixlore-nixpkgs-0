From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: minor refactor
Date: Thu, 02 Jul 2026 05:36:42 +0000
Message-ID: <537519.c4862538950@nixpkgs.nixlore.dev>
In-Reply-To: <537519@nixpkgs.nixlore.dev>
References: <537519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537519#issuecomment-4862538950
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. The only difference, which is also the improvement I intend to make, is that directories will no longer be created unconditionally.

https://github.com/NixOS/nixpkgs/blob/54695a6e9da0810faf95ea1981081d3cf5153ac1/nixos/modules/services/desktops/pipewire/pipewire.nix#L43
