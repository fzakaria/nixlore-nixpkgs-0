From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolibarr Core Discloses Sensitive Data via Authenticated Local File Inclusion in selectobject.php
Date: Sun, 19 Apr 2026 16:59:29 +0000
Message-ID: <505605.c4276384862@nixpkgs.nixlore.dev>
In-Reply-To: <505605@nixpkgs.nixlore.dev>
References: <505605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505605#issuecomment-4276384862
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #510438 which marked `dolibarr` as insecure on `nixos-25.11`. `master` has 23.02, which is not affected.
