From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] navidromePlugins.lyrics-plugin: 8.1.0 -> 9.2.0; navidromePlugins.build*: run tests
Date: Sat, 14 Nov 2026 14:35:04 +0000
Message-ID: <586076.c6878918263@nixpkgs.nixlore.dev>
In-Reply-To: <586076@nixpkgs.nixlore.dev>
References: <586076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586076#issuecomment-6878918263
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth LMK if this is a bad idea. The rust/go tests fail in the pkgsCross compilation if you try to run them directly, this builds them on the native arch but maybe it's not worth it.
