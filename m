From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined.nix: use 'lib' independent of 'currentSystem'
Date: Mon, 05 Jan 2026 14:40:58 +0000
Message-ID: <477127.c3710712799@nixpkgs.nixlore.dev>
In-Reply-To: <477127@nixpkgs.nixlore.dev>
References: <477127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477127#issuecomment-3710712799
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the issue but I don't understand how this would fix it. Isn't `lib` already independent of `currentSystem`? And we use lib from pkgs which also comes from current tree.
