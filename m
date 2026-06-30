From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 30 Jun 2026 14:57:26 +0000
Message-ID: <535319.c4844893604@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-4844893604
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Potentially you could also use lowercase d on just data_dir and hub_dir while keeping value.D for declaratively-regenerated config directories under config_dir (whose every entry is a tmpfiles f/L+/C+ rule, so removing + recreating them is safe and intentional)?

hm... I'd say: Let's keep it simple and stick with `d`. That's fine I think.
