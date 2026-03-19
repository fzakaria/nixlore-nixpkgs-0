From: "tolkonepiu" <tolkonepiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty-bin: fails to launch on aarch64-darwin with code signature invalid since 1.3.0
Date: Thu, 19 Mar 2026 15:25:13 +0000
Message-ID: <501200.c4090936866@nixpkgs.nixlore.dev>
In-Reply-To: <501200@nixpkgs.nixlore.dev>
References: <501200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501200#issuecomment-4090936866
X-GitHub-Login: tolkonepiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> remove from nix config -> rebuild -> add to nix config -> rebuild

@x-delfino that didn’t help in my case. I tried fully removing the package from the Nix config, rebuilding, then adding it back and rebuilding again, but the issue still remains. I also cleaned the Nix store, so it doesn’t seem to be caused by an old cached build.
