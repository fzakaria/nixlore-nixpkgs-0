From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zoom: modernize the recipe a bit and mark as broken
Date: Fri, 22 May 2026 14:47:36 +0000
Message-ID: <522776.c4519724566@nixpkgs.nixlore.dev>
In-Reply-To: <522776@nixpkgs.nixlore.dev>
References: <522776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522776#issuecomment-4519724566
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> INTERPRETER PANIC - Unable to find game directory '/nix/store/wlmg2aa178rv9r87gwivrbcnwalv21ny-zoom-1.1.5/share/zoom/games' (PC = #0)
> ```

I highly doubt this is my fault given that 

> `nix store make-content-addressed` gives the same result before and after

For me it fails with
```
INTERPRETER PANIC - Unable to load font -*-helvetica-medium-r-*-*-14-*-*-*-*-*-*-* or fall back to 8x13 (PC = #0)
```

both before and after this PR
