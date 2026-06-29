From: "eccgecko" <eccgecko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 29 Jun 2026 15:59:22 +0000
Message-ID: <535319.c4834509991@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-4834509991
X-GitHub-Login: eccgecko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially you could also use lowercase d on just `data_dir` and `hub_dir` while keeping `value.D` for declaratively-regenerated config directories under config_dir (whose every entry is a tmpfiles `f`/`L+`/`C+` rule, so removing + recreating them is safe and intentional)?
