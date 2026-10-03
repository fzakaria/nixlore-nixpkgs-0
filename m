From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 11:17:12 +0000
Message-ID: <569726.c5968641711@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-5968641711
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We definitely shouldn’t drop `lua5_4`. However I do support moving `pkgs.lua` to `lua5_5`, though that would require making a lot of package changes (many packages depend on 5.1/5.2).

My thoughts: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-5957221262
