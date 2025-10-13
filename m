From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Mon, 13 Oct 2025 13:22:02 +0000
Message-ID: <446033.r3331621498@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#pullrequestreview-3331621498
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you reshuffle the commits so that it's possible to check out the module init commit without eval errors due to mikeodr not in the maintainers list?

Also, I don't have the infra to test this at the moment. Are you dogfooding the module in its current form, and verified that it's working as intended (assuming you don't want to deal with writing a nixos test for this)?
