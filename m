From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] nixos/gnome: install xdg-user-dirs{,-gtk} systemd units
Date: Wed, 07 Jan 2026 22:05:05 +0000
Message-ID: <477868.r3636971896@nixpkgs.nixlore.dev>
In-Reply-To: <477868@nixpkgs.nixlore.dev>
References: <477868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477868#pullrequestreview-3636971896
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `staging-25.11` doesn't have the "removeExcluded" helper. Either that is also backported or we need to use `utils.removePackages` here
