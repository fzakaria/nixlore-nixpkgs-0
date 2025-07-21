From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.121.0 -> 1.122.0
Date: Mon, 21 Jul 2025 15:49:34 +0000
Message-ID: <427162.c3097319416@nixpkgs.nixlore.dev>
In-Reply-To: <427162@nixpkgs.nixlore.dev>
References: <427162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427162#issuecomment-3097319416
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message does not match the version bump. 

Could you also be do kind and replace the custom update script with a default nix-update? I did add the custom one on the past to exclude victorialogs, but as it was removed it should not be needed any longer


Also I can not test atm unless hydra advanced in the staging-next job, as the rebuild nukes my aarch machine.
