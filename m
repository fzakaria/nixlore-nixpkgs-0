From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chatterino2: incorrect WM class on GNOME Wayland
Date: Sat, 18 Jul 2026 07:50:38 +0000
Message-ID: <542967.c5010481208@nixpkgs.nixlore.dev>
In-Reply-To: <542967@nixpkgs.nixlore.dev>
References: <542967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542967#issuecomment-5010481208
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argv[0] should be correct, `/proc/self/exe `is the problem
