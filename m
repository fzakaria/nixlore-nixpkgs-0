From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: apply `openDefaultPorts` even if `enable` is `false`
Date: Tue, 30 Sep 2025 17:44:42 +0000
Message-ID: <444738.c3353212696@nixpkgs.nixlore.dev>
In-Reply-To: <444738@nixpkgs.nixlore.dev>
References: <444738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444738#issuecomment-3353212696
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is a good idea - my expectation setting a top level `enable` flag for a set of options is that the rest do nothing after toggling it. If others share that expectation this could lead to inadvertently opening firewall ports.
