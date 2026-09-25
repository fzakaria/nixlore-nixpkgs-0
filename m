From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefly-iii{,-data-importer}: don't run as nginx group
Date: Fri, 25 Sep 2026 14:14:12 +0000
Message-ID: <514719.r5318720572@nixpkgs.nixlore.dev>
In-Reply-To: <514719@nixpkgs.nixlore.dev>
References: <514719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514719#pullrequestreview-5318720572
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM

As this only changes the listen socket, this seems like a safe change.

systemd *should* handle permissions of StateDirectory as well.

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
