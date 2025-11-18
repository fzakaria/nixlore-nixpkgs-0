From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangowc: fix build when `enableXwayland = false`
Date: Tue, 18 Nov 2025 15:26:44 +0000
Message-ID: <462834.r3478390757@nixpkgs.nixlore.dev>
In-Reply-To: <462834@nixpkgs.nixlore.dev>
References: <462834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462834#pullrequestreview-3478390757
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now it's building using:
```nix
nix-build -E 'with import ./. {}; mangowc.override { enableXWayland = false; }'
```
https://github.com/user-attachments/assets/a1f5caa2-04c8-49d1-a323-71a98ad2ebf5

Reviewed-by: linuxmobile <linuxmobile@users.noreply.github.com>
