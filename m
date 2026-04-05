From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octobot: init at 2.1.1
Date: Sun, 05 Apr 2026 20:17:07 +0000
Message-ID: <506272.rc3037306220@nixpkgs.nixlore.dev>
In-Reply-To: <506272.rc3035024347@nixpkgs.nixlore.dev>
References: <506272@nixpkgs.nixlore.dev> <506272.rc3035024347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506272#discussion_r3037306220
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot-bin/package.nix b/pkgs/by-name/oc/octobot-bin/package.nix

> I am happy to do so, but i would like to get your opinion if it makes more sense to go this route, or use the provided binary?

I prefer building things from source to prevent supply chain attacks, but it's not a requirement in Nixpkgs, so it's up to you to decide.

> I am a bit concerned that the python packages in nixpkgs won't be the exact version in the requirements.txt.

You can either patch `requirements.txt` or use `pythonRelaxDeps`/`pythonRelaxDepsHook`.
