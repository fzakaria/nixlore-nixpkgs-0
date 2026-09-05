From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-unwrapped: 1.19.4 -> 1.20.0
Date: Sat, 05 Sep 2026 12:36:18 +0000
Message-ID: <543051.c5551861811@nixpkgs.nixlore.dev>
In-Reply-To: <543051@nixpkgs.nixlore.dev>
References: <543051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543051#issuecomment-5551861811
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinage404 `sable` is the web client, you need to serve it via a web server like nginx (see sable's docs for how that needs to be set up, there isn't a module you can just toggle on yet).

In case you are looking for the desktop client, that is not yet merged: #548099
