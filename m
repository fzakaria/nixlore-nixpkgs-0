From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: polkit native privilege escalation
Date: Sat, 06 Sep 2025 20:25:54 +0000
Message-ID: <440701.c3263185778@nixpkgs.nixlore.dev>
In-Reply-To: <440701@nixpkgs.nixlore.dev>
References: <440701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440701#issuecomment-3263185778
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is more of a feature request for `switch-to-activation` to support Polkit since it is the only part of the whole process that actually needs root.

There are probably some changes needed in `nixos-rebuild-ng` but they would be minimal.
