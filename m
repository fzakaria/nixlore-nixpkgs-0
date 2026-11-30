From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ns-3: propagated pythonEnv prevents devShells custom Python envs from working properly
Date: Mon, 30 Nov 2026 21:32:37 +0000
Message-ID: <595801.c7292554281@nixpkgs.nixlore.dev>
In-Reply-To: <595801@nixpkgs.nixlore.dev>
References: <595801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595801#issuecomment-7292554281
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround we can swap the order of the packages in the `shell.nix`
```nix
packages = [
  pythonEnv
  ns-3
];
```

Which will put priority on the python env with our custom packages.

But it still doesn't feel right.
