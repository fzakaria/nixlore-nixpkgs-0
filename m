From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: harden using suggested hardening options
Date: Sun, 26 Apr 2026 07:21:35 +0000
Message-ID: <513525.r4176657428@nixpkgs.nixlore.dev>
In-Reply-To: <513525@nixpkgs.nixlore.dev>
References: <513525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513525#pullrequestreview-4176657428
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The link also has this warning: `The following restrictions are not compatible with [Tailscale SSH](https://tailscale.com/docs/features/tailscale-ssh), as providing administrative access necessitates creating sessions using the privileges of another user.`

For this reason, there should be an option to easily turn on or off the hardening.
As this risk locking out users out of their ssh access, the decision whether hardening should be applied, should then depend on `stateVersion`.
