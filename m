From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/netbird:_add_client_options_for_DNS,_rout?= =?utf-8?q?ing,_SSH,_rosenpass_an=E2=80=A6?=
Date: Mon, 09 Feb 2026 07:48:30 +0000
Message-ID: <487627.c3869903988@nixpkgs.nixlore.dev>
In-Reply-To: <487627@nixpkgs.nixlore.dev>
References: <487627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487627#issuecomment-3869903988
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of what this PR does seems to go against https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md . Having these options just adds more maintenance burden onto the module, while also somewhat limiting it.

I think the reasonable thing to do, would instead be to explain better how `services.netbird.clients.<name>.environment` works, ie. link to the Netbird documentation specifying you can do `NB_<flag-name>`.

In theory the module (the one currently merged into nixpkgs), could also make use of deprecating some of the options, as they don't make any sense to include in the module.
