From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smfh: 1.6 -> 1.7
Date: Fri, 24 Jul 2026 09:18:06 +0000
Message-ID: <545118.c5068221584@nixpkgs.nixlore.dev>
In-Reply-To: <545118@nixpkgs.nixlore.dev>
References: <545118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545118#issuecomment-5068221584
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance we can merhe this without the CI? 1.7 fixes a critical GC-related bug that affects all Hjem users using `pkgs.smfh` as the linker. Also any smfh users using it directly.
