From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: fix darwin build
Date: Tue, 24 Mar 2026 12:19:47 +0000
Message-ID: <503001.c4117774564@nixpkgs.nixlore.dev>
In-Reply-To: <503001@nixpkgs.nixlore.dev>
References: <503001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503001#issuecomment-4117774564
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one more thing we could do to avoid rebuilds on Linux, since the patch is only needed for Darwin, is to make the patch conditional on `stdenv.hostPlatform.isDarwin` and use empty list if not.
