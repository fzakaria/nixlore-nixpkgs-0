From: "jaghili" <jaghili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpcs3: error loading libwolfssl
Date: Thu, 16 Jul 2026 18:21:43 +0000
Message-ID: <518208.c4995227026@nixpkgs.nixlore.dev>
In-Reply-To: <518208@nixpkgs.nixlore.dev>
References: <518208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518208#issuecomment-4995227026
X-GitHub-Login: jaghili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using nix 26.05, added `rpcs3` in my configuration.nix and I get the same error message when I launch : 

```
~ >> rpcs3 
rpcs3: error while loading shared libraries: libwolfssl.so.44: cannot open shared object file: No such file or directory
```

Edit: flake.lock was too old. `sudo nix flake update nixpkgs && sudo nixos-rebuild switch` **fixed** everything.
