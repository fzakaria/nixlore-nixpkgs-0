From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: Always run with `-automigrate` flag
Date: Sat, 30 May 2026 22:25:25 +0000
Message-ID: <514110.c4585025272@nixpkgs.nixlore.dev>
In-Reply-To: <514110@nixpkgs.nixlore.dev>
References: <514110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514110#issuecomment-4585025272
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #482854.

@bhankas Can one of the PRs be merged? Without this, upgrade to 26.05 is problematic. If you want handle downgrades (as written in the other PR) `-automigrate` can be set as the default value of `extraArgs`. This would allow people to remove it in their configuration if needed.
