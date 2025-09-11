From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: add powerpc-linux to meta.platforms
Date: Thu, 11 Sep 2025 13:46:42 +0000
Message-ID: <441816.c3280808183@nixpkgs.nixlore.dev>
In-Reply-To: <441816@nixpkgs.nixlore.dev>
References: <441816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441816#issuecomment-3280808183
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While you are here, please add nix-update-script and remove meta = with lib; There is also new 1.8.3 version

I don't think this is in scope of this PR ~~, but since it's such a small change anyways, I opened a new PR: https://github.com/NixOS/nixpkgs/pull/442039
I don't think adding an explicit update script is worth it, since r-ryantm will pick it up regardless~~
libunwind has already been updated on staging
