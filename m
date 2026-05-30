From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wl-mirror: `wl-present` should not pull `kofi` in by default
Date: Sat, 30 May 2026 14:45:53 +0000
Message-ID: <525314.c4583134823@nixpkgs.nixlore.dev>
In-Reply-To: <525314@nixpkgs.nixlore.dev>
References: <525314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525314#issuecomment-4583134823
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround is, if you don't use it, to disable the example script(s)

```nix
(wl-mirror.override {installExampleScripts = false;})
```

I am thinking about either dropping the PATH wrapper or disabling the example script by default, since it only seems to work well with certain compositors.
