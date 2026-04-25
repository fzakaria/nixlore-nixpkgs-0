From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: default `useEmbeddedBitmaps` to `true` unconditionally
Date: Sat, 25 Apr 2026 16:02:14 +0000
Message-ID: <513367.r4175819825@nixpkgs.nixlore.dev>
In-Reply-To: <513367@nixpkgs.nixlore.dev>
References: <513367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513367#pullrequestreview-4175819825
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving for dropping the incorrect use of `system.stateVersion`.

Haven't verified if this change is causing any issue... But it would have (and would have been weirder to debug) already with the previous version, so there's no concern here about that.

(If there are issues, it still cannot depend on `system.stateVersion`, FWIW.)

Thanks!

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
