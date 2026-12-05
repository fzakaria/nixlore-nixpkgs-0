From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: firefox module selected language packs fail for librewolf 161.0.1-1
Date: Sat, 05 Dec 2026 10:17:10 +0000
Message-ID: <597863.c7436335411@nixpkgs.nixlore.dev>
In-Reply-To: <597863@nixpkgs.nixlore.dev>
References: <597863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597863#issuecomment-7436335411
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/509190#issuecomment-4231326794

Librewolf does not support installing languagepacks. The fix should be to add all of them at build time. This is what upstream does.
