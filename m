From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave: Some text is not rendering
Date: Sun, 01 Feb 2026 00:32:19 +0000
Message-ID: <459131.c3829849909@nixpkgs.nixlore.dev>
In-Reply-To: <459131@nixpkgs.nixlore.dev>
References: <459131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459131#issuecomment-3829849909
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS, I could fix the issue in my `chromium` by installing `noto-fonts-cjk-sans`:

```nix
    fonts.packages = with pkgs; [
      noto-fonts-cjk-sans # fixes e.g. Chinese characters being invisible in chromium
    ];
```

I still wonder why this is newly necessary, and wasn't necessary before.
