From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epkowa: disable pipefail for rpm2cpio|cpio install phases
Date: Thu, 03 Sep 2026 05:46:08 +0000
Message-ID: <556059.c5521129015@nixpkgs.nixlore.dev>
In-Reply-To: <556059@nixpkgs.nixlore.dev>
References: <556059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556059#issuecomment-5521129015
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you should probably restore pipefail at the end of installPhase, otherwise all subsequent phases plus setup.sh code is affected by the change.

done!
