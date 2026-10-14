From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImageScale: fix build
Date: Wed, 14 Oct 2026 08:05:58 +0000
Message-ID: <573783.c6163828210@nixpkgs.nixlore.dev>
In-Reply-To: <573783@nixpkgs.nixlore.dev>
References: <573783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573783#issuecomment-6163828210
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, would be useful to know which platforms this is supposed to fix perlPackages.ImageScale build on. Builds fine for me on master with x86 linux
*edit* I see, this is fallout from gcc 16 being merged. Thanks, can reproduce the failure in master.
