From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: remove discontinued package
Date: Tue, 08 Dec 2026 15:51:21 +0000
Message-ID: <530186.c7522458474@nixpkgs.nixlore.dev>
In-Reply-To: <530186@nixpkgs.nixlore.dev>
References: <530186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530186#issuecomment-7522458474
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to resolve conflicts and update deprecation wording:

- dropped release notes; package removal should not usually have a release note
- only mention nma-nix flake in commit message, not removal error text
- explicitly mention amethyst-mod-manager (available in nixpkgs) as a good alternative in removal error text

I'll merge later if no objection, as the PR is (in-principle) already approved.
