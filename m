From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable startSession for run0
Date: Mon, 14 Sep 2026 17:52:31 +0000
Message-ID: <553446.r5201048302@nixpkgs.nixlore.dev>
In-Reply-To: <553446@nixpkgs.nixlore.dev>
References: <553446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553446#pullrequestreview-5201048302
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/user-attachments/assets/a7f9e110-90fe-4b29-b45e-e4dd8db868d9
Seems to do what it says on the lid.

I'd like a second set of eyes (@zimward). And maybe we should move these configurations to `nixos/modules/security/run0.nix` because that'd make a LOT more sense (this is in boot/systemd for historical reasons, before we had a dedicated run0 module). Then zimward would get pings on these pam run0 changes too. But feel free to reject that move as out of scope for this PR, then i'll merge this and send a follow-up moving this.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
