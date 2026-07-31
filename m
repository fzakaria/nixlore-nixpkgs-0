From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: fix build by patching out pkg_resources
Date: Fri, 31 Jul 2026 21:30:58 +0000
Message-ID: <541223.c5147640490@nixpkgs.nixlore.dev>
In-Reply-To: <541223@nixpkgs.nixlore.dev>
References: <541223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541223#issuecomment-5147640490
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fixed this in https://github.com/kha-white/mokuro/pull/166, and https://github.com/NixOS/nixpkgs/pull/547033 has been merged.
The auto-update did not explicitly add the `packaging` dependency, but it is propagated from another package, so it's fine.
Next manual update I'll try to explictly add `packaging`
