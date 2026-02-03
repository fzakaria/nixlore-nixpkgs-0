From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: fix unneccessary reloads
Date: Tue, 03 Feb 2026 16:52:03 +0000
Message-ID: <483139.r3746400556@nixpkgs.nixlore.dev>
In-Reply-To: <483139@nixpkgs.nixlore.dev>
References: <483139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483139#pullrequestreview-3746400556
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is an improvement over unnecessary reloads.

However, if using a systemd user service with the nixos option (home-manager is not affected) to launch quickshell, a manual service reload will be needed in case of a package or config update.

This is due to `restartTriggers` not working on systemd user services made using the nixos option.

Reviewed-by: Gliczy <Gliczy@users.noreply.github.com>
