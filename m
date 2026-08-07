From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Fri, 07 Aug 2026 10:41:05 +0000
Message-ID: <548704.c5215992128@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5215992128
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And even if someone notices the removal of some theme on 26.11 update, a revert of a drop is by definition non-breaking and can be backported.
>
The point is different. There are some modular (custom? but deployed online) Nix configurations that use several GTK themes that a user can select. If a user rollbacks to a previous generation, and then wants to update several tools by "nixos-rebuild" command, it cannot because it will get the error. So here the solution would be: switching back to 26.05 (that means also getting older versions of some tools); rework the entire mentioned modular configurations code to remove those impacted pkg themes and add some (and prob unwanted), just to unlock the situation.

Btw the entire situation is simply crazy from the end-user pov. Bad-managed actions => big impacts. The basis of IT management.
