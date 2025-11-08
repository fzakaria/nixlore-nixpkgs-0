From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sat, 08 Nov 2025 10:45:27 +0000
Message-ID: <459626.c3506431704@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#issuecomment-3506431704
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which executables do you have on linux? I'm not familiar with odamex so I'm not sure if only odalaunch and odamex are needed.
This is what I did to get it working: patched the GUI fix I linked in previous comment, included in installPhase the odamex.app and changed odamex bindir to Applications, since it looks for odamex.app/Contents/MacOS/odamex
