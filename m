From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-vibe: 2.0.2 -> 2.1.0, python3Packages.agent-client-protocol: 0.7.1 -> 0.8.0
Date: Wed, 11 Feb 2026 21:46:41 +0000
Message-ID: <489527.rc2795686101@nixpkgs.nixlore.dev>
In-Reply-To: <489527.rc2795556982@nixpkgs.nixlore.dev>
References: <489527@nixpkgs.nixlore.dev> <489527.rc2795556982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489527#discussion_r2795686101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix

It relaxes the local networking restraints of the darwin sandbox. For example it allows port bindings from within the sandbox.
