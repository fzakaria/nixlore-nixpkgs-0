From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: droidcam-obs: plugin doesn't load because of libvacodec version too high
Date: Mon, 08 Dec 2025 10:46:26 +0000
Message-ID: <468755.c3626269286@nixpkgs.nixlore.dev>
In-Reply-To: <468755@nixpkgs.nixlore.dev>
References: <468755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468755#issuecomment-3626269286
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok i feel real stupid now cuz i thought the latest commit was before the latest release but apparently not lmao

but anyway, that override didn't work for some reason, kept telling me it wasn't a type of package, but when i put these in a local package it did worked and built, and obs loads with it just fine it seems

tho the issue is that im not sure if we can update the package in the nixpkgs, cuz here we uses a stable release and not the upstream
