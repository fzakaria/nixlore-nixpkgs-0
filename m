From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apvlv: 0.6.0 -> 0.7.0; fix build with CMake 4
Date: Wed, 08 Oct 2025 18:18:27 +0000
Message-ID: <450001.c3382705104@nixpkgs.nixlore.dev>
In-Reply-To: <450001@nixpkgs.nixlore.dev>
References: <450001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450001#issuecomment-3382705104
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately open and openDir (o and O) don't seem to work yet.

As it turns out, this was caused by `QT_QPA_PLATFORMTHEME=gnome` on my system. Not sure if this is an issue with apvlv (which doesn't do anything fancy, just `QFileDialog::getOpenFileName` etc., but I opened https://github.com/naihe2010/apvlv/issues/100 anyways) or Qt6.

Either way, I don't think this is our responsibility to fix!
