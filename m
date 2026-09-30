From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgit: use copyDesktopItems for desktop entry installation
Date: Wed, 30 Sep 2026 11:19:07 +0000
Message-ID: <566799.c5910100797@nixpkgs.nixlore.dev>
In-Reply-To: <566799@nixpkgs.nixlore.dev>
References: <566799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566799#issuecomment-5910100797
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also can't easily verify the hash - the SHA-256 for the latest 26.1 build should be d8a8d435a6dc379e9c20139137ef98665c7626e8ae37f24c1035631e8d30ab0f.

@tmssngr Yes I have no idea what happened to https://github.com/NixOS/nixpkgs/pull/552736 so it had a wrong hash.

`copyDesktopItems` is a hook in Nixpkgs to automatically install desktop files in `desktopItems`.
