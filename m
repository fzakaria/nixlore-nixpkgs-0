From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insecure allow requires versioned package name.
Date: Wed, 18 Mar 2026 17:06:35 +0000
Message-ID: <500776.c4084156933@nixpkgs.nixlore.dev>
In-Reply-To: <500776@nixpkgs.nixlore.dev>
References: <500776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500776#issuecomment-4084156933
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i do this for librewolf-bin, should work similarly here

```nix
    nixpkgs.config.permittedInsecurePackages = [
      "librewolf-bin-unwrapped-${librewolf.version}"
      "librewolf-bin-${librewolf.version}"
    ];
```
