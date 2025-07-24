From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsoup_2_4: mark vulnerable
Date: Thu, 24 Jul 2025 08:09:45 +0000
Message-ID: <427813.c3112489155@nixpkgs.nixlore.dev>
In-Reply-To: <427813@nixpkgs.nixlore.dev>
References: <427813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427813#issuecomment-3112489155
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, i just confirmed:
Current `caja-extensions` disables `gupnp` support: `caja-extensions> configure:  upnp sendto plugin disabled`: https://hydra.nixos.org/build/303075250/nixlog/1

The diff for fixing this is trivial, i'll just push that to here.
