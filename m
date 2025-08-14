From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitFull: fix cross compilation evaluate and build
Date: Thu, 14 Aug 2025 22:05:21 +0000
Message-ID: <432788.c3189988261@nixpkgs.nixlore.dev>
In-Reply-To: <432788@nixpkgs.nixlore.dev>
References: <432788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432788#issuecomment-3189988261
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 5000+ rebuild count -- you'll want to either retarget to staging, or make the new `postPatch` string conditional on `hostPlatform != buildPlatform`.
