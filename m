From: "wra-bradshaw" <wra-bradshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container: won't start
Date: Sat, 27 Sep 2025 10:04:16 +0000
Message-ID: <445648.c3341466897@nixpkgs.nixlore.dev>
In-Reply-To: <445648@nixpkgs.nixlore.dev>
References: <445648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445648#issuecomment-3341466897
X-GitHub-Login: wra-bradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  environment.systemPackages = [
    pkgs.container
  ];
  environment.pathsToLink = [
    "/libexec"
  ];
```
Or do this for nix-darwin
