From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: bwrap bind /etc/nixos/ and /etc/xdg/
Date: Fri, 14 Nov 2025 16:16:00 +0000
Message-ID: <457891.c3533510132@nixpkgs.nixlore.dev>
In-Reply-To: <457891@nixpkgs.nixlore.dev>
References: <457891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457891#issuecomment-3533510132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why our fhs env will look like that ...?

Otherwise /etc/nixos just doesn't exist in the fhs and you cannot edit it there.

> Does it allow any user to modify the config?

The FHS is not granting any new priviliges.

> Why don't we expose as many paths as possible?

It is shadowed by the /etc bind IIRC.
