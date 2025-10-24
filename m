From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.lux-lua: symlink to 5.1 directory
Date: Fri, 24 Oct 2025 16:23:22 +0000
Message-ID: <455208.c3443977285@nixpkgs.nixlore.dev>
In-Reply-To: <455208@nixpkgs.nixlore.dev>
References: <455208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455208#issuecomment-3443977285
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there any scenario where installing to share/lua/jit/lux.so make sense ? looking at lua https://github.com/lua/lua/blob/fca974486d12aa29bb6d731fdb5b25055157ece8/luaconf.h#L254 or luajit header, seems like the folder is always "5.1" so maybe it's best to change upstream path (if possible ?). Otherwise not opposed to working around it here.
