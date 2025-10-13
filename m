From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupytext: 1.17.2 -> 1.17.3
Date: Mon, 13 Oct 2025 10:59:36 +0000
Message-ID: <448379.c3396998580@nixpkgs.nixlore.dev>
In-Reply-To: <448379@nixpkgs.nixlore.dev>
References: <448379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448379#issuecomment-3396998580
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a bit crude, but should let you get it built
> 
> [1.17.3.patch](https://github.com/user-attachments/files/22704648/1.17.3.patch) [a.patch](https://github.com/user-attachments/files/22704650/a.patch) [b.patch](https://github.com/user-attachments/files/22704651/b.patch)
> 
> ```
> nix-build -A python3Packages.jupytext
> /nix/store/0y52br1yz44a48p402k1ddysgjn5vspk-python3.13-jupytext-1.17.3
> ```
> 
> a and b are same patches, i just dont know how to have different striplen with patch from store path
> 
> btw the way i found the issue is in yarn-berry-config-hook,sh add --immutable to yarn install and then yarn will tell you why it wants to connect to internet

Thanks @kirillrdy. It works indeed. I added you as a co-author.
