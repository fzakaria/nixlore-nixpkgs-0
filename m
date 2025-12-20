From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: fix overriding pnpm version for backwards compatibility
Date: Sat, 20 Dec 2025 10:54:53 +0000
Message-ID: <472669.c3677725225@nixpkgs.nixlore.dev>
In-Reply-To: <472669@nixpkgs.nixlore.dev>
References: <472669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472669#issuecomment-3677725225
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also mentioned the customization interface which seems to work well too:

```nix
            (fetchPnpmDeps args).override {
              pnpm = pnpm';
            }
```

I prefer the current approach, it also saves some small unnecessary evaluation.
