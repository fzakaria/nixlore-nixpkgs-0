From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: fix setup script to add allow and block lists
Date: Thu, 19 Mar 2026 07:37:53 +0000
Message-ID: <501100.c4088369026@nixpkgs.nixlore.dev>
In-Reply-To: <501100@nixpkgs.nixlore.dev>
References: <501100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501100#issuecomment-4088369026
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this happens here: https://github.com/pi-hole/pi-hole/blob/a393dd83f3c2efb524683a5d893494a1d414a253/automated%20install/basic-install.sh#L1660, which I am pretty sure doesn't get called. Seems like it may be an issue if this doesn't get called more regularly, as that is the intended usage from the pi-hole team.
