From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.5.0 -> 2.3.0
Date: Sat, 10 Jan 2026 20:32:37 +0000
Message-ID: <465183.rc2678961817@nixpkgs.nixlore.dev>
In-Reply-To: <465183.rc2678938920@nixpkgs.nixlore.dev>
References: <465183@nixpkgs.nixlore.dev> <465183.rc2678938920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465183#discussion_r2678961817
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix

the update.sh script combines nix-update with manually running the updater for gradle

To run the update script itself instead of the default nix-update logic, you have to do `nix-update -u stirling-pdf`
