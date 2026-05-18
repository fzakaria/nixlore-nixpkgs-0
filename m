From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Mon, 18 May 2026 18:04:28 +0000
Message-ID: <493708.c4480464797@nixpkgs.nixlore.dev>
In-Reply-To: <493708@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#issuecomment-4480464797
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference shouldn't matter in most cases.

Your way starts the server upon systemd's `graphical-session.target`, while my way adds the `.desktop` file to be started by `xdg`. These are almost always the same thing, but see https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2914048165
