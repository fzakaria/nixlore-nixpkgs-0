From: "cezdro" <cezdro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easyeffects: crashes when it opens file picker
Date: Wed, 03 Dec 2025 11:21:01 +0000
Message-ID: <467263.c3606384420@nixpkgs.nixlore.dev>
In-Reply-To: <467263@nixpkgs.nixlore.dev>
References: <467263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467263#issuecomment-3606384420
X-GitHub-Login: cezdro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar problem with Zen Browser after replacing `wrapGAppsHook` with `wrapGAppsHook4` instead of `wrapGAppsHook3`. Maybe despite switching to Qt, EasyEffects still requires that hook?
