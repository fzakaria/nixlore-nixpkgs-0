From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.5.0 -> 0.35.0
Date: Tue, 14 Apr 2026 19:00:56 +0000
Message-ID: <509106.c4246407833@nixpkgs.nixlore.dev>
In-Reply-To: <509106@nixpkgs.nixlore.dev>
References: <509106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509106#issuecomment-4246407833
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's another suite of tests. This one is failing ironically because of the special handling `nono` does for nix/nixos but breaks the test inside the nix build sandbox.

I'll ignore these when I'm home. Maybe we can adjust the logic upstream in the future.
