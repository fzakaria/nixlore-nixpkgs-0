From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: Move `updateScript` to `gitUpdater`
Date: Sun, 08 Mar 2026 02:09:27 +0000
Message-ID: <494880.c4017972891@nixpkgs.nixlore.dev>
In-Reply-To: <494880@nixpkgs.nixlore.dev>
References: <494880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494880#issuecomment-4017972891
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as the r-ryantm bot doesn't seem to pick up new Buildbox releases on the nix-update-script method.

No, it picks them up fine. The update is failing because it doesn't build afterwards (so it doesn't make a PR). See https://nixpkgs-update-logs.nix-community.org/buildbox/2026-03-02.log (and others under https://nixpkgs-update-logs.nix-community.org/buildbox/)
