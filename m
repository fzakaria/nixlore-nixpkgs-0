From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/treewide: use security.pam.pam_unixModulePath everywhere
Date: Thu, 25 Jun 2026 21:46:38 +0000
Message-ID: <535402.c4804434676@nixpkgs.nixlore.dev>
In-Reply-To: <535402@nixpkgs.nixlore.dev>
References: <535402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535402#issuecomment-4804434676
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect no rebuilds except account-utils package and test. The default of pam_unixModulePath/enableLegacySettings should match what was replaced.
