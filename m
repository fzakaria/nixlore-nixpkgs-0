From: "rclement" <rclement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ente-desktop: 1.7.24 -> 1.7.27
Date: Thu, 01 Oct 2026 18:10:59 +0000
Message-ID: <557792.c5937566450@nixpkgs.nixlore.dev>
In-Reply-To: <557792@nixpkgs.nixlore.dev>
References: <557792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557792#issuecomment-5937566450
X-GitHub-Login: rclement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know if I should be asking this here, but apparently the automatic backport failed per the above notification, and if using nixos-26.05 with `ente-desktop` it fails to build because of the deprecated electron dependency with previous version 1.7.22 (only way to fix the nixos stable build is to pick the ente-desktop from unstable source).

Could the backport be fixed? @wrench-exile-legacy @r-vdp 
(again, if this is not the place to ask for this, please advise)
