From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 29 Sep 2026 12:36:18 +0000
Message-ID: <535319.c5890435814@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5890435814
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Did you set `cfg.settings.config.api.server.online_client.credentials_path`? `cscli capi register` won't be executed if this attribute isn't set.

Hi, no, I have not set, why there is no sensible default for it, why would it be necessary to set it? When I set it, it works indeed! But I would suggest setting default for it, as it's rather obvious that it must be stored somewhere.
