From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: unstable-2023-02-27 -> 6.0.0
Date: Sat, 09 Aug 2025 11:33:25 +0000
Message-ID: <429891.c3170643153@nixpkgs.nixlore.dev>
In-Reply-To: <429891@nixpkgs.nixlore.dev>
References: <429891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429891#issuecomment-3170643153
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I did a fix on the C test and another one that depended on `/bin/true`. Otherwise I just had issues on `graphics` tests that depended on X11 that fails because I am on Wayland.
