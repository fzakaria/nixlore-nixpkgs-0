From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Allow null values for publicKey and privateKeyFile
Date: Tue, 25 Nov 2025 11:22:01 +0000
Message-ID: <464064.c3575158560@nixpkgs.nixlore.dev>
In-Reply-To: <464064@nixpkgs.nixlore.dev>
References: <464064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464064#issuecomment-3575158560
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @N4CH723HR3R, I'm not sure I understand what's blocking you, can't you use `sops-nix` to provision `privateKeyFile` and use `rad-system` (the wrapper for `rad`)? This said, beware that by design using `rad-system` with this service is mostly limited to functionalities related to seeding, for development there is a `services.radicle` module in `home-manager` (which requires to unencrypt the key though because it cannot prompt for its password, at least until better support by radicle).

i wanted to seed my NixConfig while editing&commiting to it with a CI/CD pipeline in the future. does that mean i should run 2 seperate radicles?
