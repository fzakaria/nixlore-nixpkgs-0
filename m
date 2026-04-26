From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: marked supported on Darwin but dependency isn't
Date: Sun, 26 Apr 2026 18:41:21 +0000
Message-ID: <513758.c4322725085@nixpkgs.nixlore.dev>
In-Reply-To: <513758@nixpkgs.nixlore.dev>
References: <513758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513758#issuecomment-4322725085
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Little clarification: I tried to add this package via standalone Home Manager, not via `nix-darwin` as such:

```nix
home.packages = [ pkgs.github-desktop ];
```
