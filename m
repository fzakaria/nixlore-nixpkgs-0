From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nlua: keep the full shebang
Date: Tue, 04 Aug 2026 21:08:48 +0000
Message-ID: <549290.c5184651111@nixpkgs.nixlore.dev>
In-Reply-To: <549290@nixpkgs.nixlore.dev>
References: <549290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549290#issuecomment-5184651111
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to get rid of the /usr/bin/env else I get 

```
       > sh: nlua: not found
       For full logs, run:
         nix log /nix/store/frn6p7m2vw08mpivdb3lirxc26zw007h-lua5.1-haskell-tools.nvim-10.0.1-1.drv
❯ cat /nix/store/6q1rydn8ywb70vps7kds5p217mhh0xln-lua5.1-nlua-0.3.1-1/bin/nlua
#!/usr/bin/env -S 
```

so dont merge yet

FYI this is what we were removing `-u NONE -U NONE -N -i NONE`
