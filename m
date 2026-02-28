From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roon-server: in-app update does not work
Date: Sat, 28 Feb 2026 21:41:17 +0000
Message-ID: <493656.c3977969761@nixpkgs.nixlore.dev>
In-Reply-To: <493656@nixpkgs.nixlore.dev>
References: <493656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493656#issuecomment-3977969761
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating roon from inside roon cannot work and will never work on nix.  If you install roon-server with nix then you must upgrade it with nix. There is nothing we as nix packagers can do. 

The UX is unfortunate but it's not our fault. If anything you could try bringing this up to Roon and ask them to detect when the software is installed with nix and not show the upgrade banner.
