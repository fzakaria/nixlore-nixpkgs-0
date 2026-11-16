From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zcbor: mark as broken
Date: Mon, 16 Nov 2026 01:00:54 +0000
Message-ID: <588688.c6904414827@nixpkgs.nixlore.dev>
In-Reply-To: <588688@nixpkgs.nixlore.dev>
References: <588688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588688#issuecomment-6904414827
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for flagging this. The root cause is cbor2 6, which zcbor 0.9.x doesn't support. #588833 fixes it by backporting upstream's cbor2 6 support (submitted upstream as nordicsemi/zcbor#668), so I'd prefer that over marking the package broken.
