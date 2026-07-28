From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Tue, 28 Jul 2026 21:59:14 +0000
Message-ID: <544393.c5110124420@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5110124420
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just dropping some notes here for reference:

* Moonshine 0.14.0 added sleep inhibition via polkit, which should eventually be added to the nixos module (probably as a boolean toggle; upstream intends it to be optional and gates this behind adding a user to the `moonshine` group).
* There's also now a TIPS.md file in upstream that is probably worth linking to from this package's settings docstring, since it recommends things like wrapping in `gamemode` that may be desirable for many use cases.
* If we want to have tests, they could run `moonshine healthcheck` (not sure how feasible this is in a VM)
