From: "skrmc" <skrmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Wed, 26 Aug 2026 15:34:07 +0000
Message-ID: <551713.c5427545046@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5427545046
X-GitHub-Login: skrmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moraxyc 69d284e fails to build on x86_64-linux as `autoPatchelf` picks up a new musl prebuild in 26.820.60940. It should be removed alongside the other unused musl prebuilds.
