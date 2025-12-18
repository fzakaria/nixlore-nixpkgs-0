From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mesa / steam
Date: Thu, 18 Dec 2025 15:27:56 +0000
Message-ID: <472077.c3670851748@nixpkgs.nixlore.dev>
In-Reply-To: <472077@nixpkgs.nixlore.dev>
References: <472077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472077#issuecomment-3670851748
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you setting `nix.settings.extra-platforms` somewhere in your config?

I do, but I forgot for what reason I did
```nix
{
  nix = {
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];

    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      extra-platforms = [
        "x86_64-linux"
        "aarch64-linux"
      ];
```
