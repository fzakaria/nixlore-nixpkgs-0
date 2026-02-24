From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.13-cypari2
Date: Tue, 24 Feb 2026 17:40:50 +0000
Message-ID: <493718.c3953700351@nixpkgs.nixlore.dev>
In-Reply-To: <493718@nixpkgs.nixlore.dev>
References: <493718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493718#issuecomment-3953700351
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already fixed by #493368, but you will also hit rpy2 (https://github.com/rpy2/rpy2/issues/1218) and jupyter-sphinx (#493375) failures if you try to build Sage. I will look at them soon.
