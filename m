From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: disable refused connections logging
Date: Wed, 08 Apr 2026 04:44:10 +0000
Message-ID: <507761.c4203892646@nixpkgs.nixlore.dev>
In-Reply-To: <507761@nixpkgs.nixlore.dev>
References: <507761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507761#issuecomment-4203892646
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having refused logging is useful, perhaps we could use `ulogd` for that and log into separate files. But i do agree with turning off the kernel logging default...
