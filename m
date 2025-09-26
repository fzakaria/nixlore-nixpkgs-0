From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: veloren: nixos assets path doesn't work when launched via $PATH / bare name
Date: Fri, 26 Sep 2025 06:36:53 +0000
Message-ID: <446235.c3336996376@nixpkgs.nixlore.dev>
In-Reply-To: <446235@nixpkgs.nixlore.dev>
References: <446235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446235#issuecomment-3336996376
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> instead of `/proc/self/exe`.

might be safer to use https://doc.rust-lang.org/stable/std/fs/fn.canonicalize.html
