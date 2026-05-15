From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: don't restart niri.service on switch
Date: Fri, 15 May 2026 05:40:54 +0000
Message-ID: <519740.c4457203746@nixpkgs.nixlore.dev>
In-Reply-To: <519740@nixpkgs.nixlore.dev>
References: <519740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4457203746
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like with this PR the override created a `niri.service` file in `/etc/systemd/user/niri.service` which is picked up by systemd instead of Niri's own service file, along with the intended overrides?
