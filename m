From: "dot-file" <dot-file@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgdata: depends on insecure libsoup_2_4
Date: Sat, 16 Aug 2025 00:17:44 +0000
Message-ID: <433575.c3193048972@nixpkgs.nixlore.dev>
In-Reply-To: <433575@nixpkgs.nixlore.dev>
References: <433575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433575#issuecomment-3193048972
X-GitHub-Login: dot-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was another package that depended on libsoup_2_4 all along... And that's ulauncher that has a dependency on webkitgtk_4_0 which in turn depends on libsoup_2_4 (there is already an issue about this https://github.com/NixOS/nixpkgs/issues/430262). I don't use ulauncher anyway so removing it from my config solved the issue
