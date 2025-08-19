From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kanata: using `configFile`; error: "Could not find the config file..."
Date: Tue, 19 Aug 2025 20:56:54 +0000
Message-ID: <434792.c3202199328@nixpkgs.nixlore.dev>
In-Reply-To: <434792@nixpkgs.nixlore.dev>
References: <434792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434792#issuecomment-3202199328
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work when you do 
```nix
configFile = "${./qwerty.kbd}"
```
?
