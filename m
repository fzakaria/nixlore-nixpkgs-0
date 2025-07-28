From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: allow use with other WM/DE
Date: Mon, 28 Jul 2025 13:26:15 +0000
Message-ID: <428803.c3127238785@nixpkgs.nixlore.dev>
In-Reply-To: <428803@nixpkgs.nixlore.dev>
References: <428803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428803#issuecomment-3127238785
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~My question remains: what does this do that can't already be done with `services.displayManager.sessionPackages` and `services.displayManager.defaultSession`? Is this specifically for autologin? Because right now the commit message and description are misleading in the sense that cosmic-greeter can already be used with other WMs and DEs, as I have already demonstrated.~~

Never mind, I figured it out; I forgot that greetd itself needed a compositor to back itself :facepalm:
