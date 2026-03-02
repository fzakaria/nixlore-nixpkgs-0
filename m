From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Mon, 02 Mar 2026 13:03:52 +0000
Message-ID: <493446.c3984275238@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3984275238
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a recap that could be useful especially for others. Since this conversation considered many options, here is my config: https://codeberg.org/plavsic/nixos-configuration/src/commit/fcc3f3551fb026437774e3f3957bd91993f521d6/modules/modem.nix/

Note that you need to enable the following as well:

```
  security = {
    run0 = {
      wheelNeedsPassword = false;
    };
  };
```
