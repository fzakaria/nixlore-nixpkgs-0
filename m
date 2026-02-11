From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: echo "setting up /etc..." into stderr
Date: Wed, 11 Feb 2026 02:26:34 +0000
Message-ID: <489216.c3881756131@nixpkgs.nixlore.dev>
In-Reply-To: <489216@nixpkgs.nixlore.dev>
References: <489216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489216#issuecomment-3881756131
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada This PR is closely related to `nixos-rebuild`, and I'm also proposing a different solution directly in `nixos-rebuild` due to the fragility of this fix.

> This PR isn't a perfect solution though, since there might be other places in the code where something prints to stdin. Perhaps instead of this it'd be best to redirect all output from "subprocesses" within nixos-rebuild to stderr?
