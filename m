From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Fix rebuild when `compressStep = false`
Date: Mon, 25 May 2026 13:06:20 +0000
Message-ID: <523928.c4534502167@nixpkgs.nixlore.dev>
In-Reply-To: <523928@nixpkgs.nixlore.dev>
References: <523928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523928#issuecomment-4534502167
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, I didn't notice that KiCad now creates a reference to the global `{fp,sym}-lib-table` instead of copying every single library into that menu. Nevermind, it works for me as expected, both with a clean start (if I delete `~/.config/kicad/10.0`) and if I reset the libraries from the menu.
