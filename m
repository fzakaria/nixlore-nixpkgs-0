From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fex-emu: dependencies of guest thunk libs not linked properly
Date: Sat, 25 Apr 2026 09:13:06 +0000
Message-ID: <513303.c4318616577@nixpkgs.nixlore.dev>
In-Reply-To: <513303@nixpkgs.nixlore.dev>
References: <513303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513303#issuecomment-4318616577
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

additionally. `libEGL-guest.so` needs `libGL.so.1` but doesn't have an RPATH for it. likewise `libGL-guest.so` needs `libX11.so.6`.
