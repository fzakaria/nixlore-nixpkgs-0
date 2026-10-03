From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Sat, 03 Oct 2026 13:43:46 +0000
Message-ID: <557626.c5969745763@nixpkgs.nixlore.dev>
In-Reply-To: <557626@nixpkgs.nixlore.dev>
References: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626#issuecomment-5969745763
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this using chaotic-cx/nyx version of mesa, it is compiled with glibc 2.44 while nixpkgs uses glibc 2.42 with other packages. Going back to nixpkgs version of mesa worked for me.
