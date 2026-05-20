From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] mastodon: 4.5.9 -> 4.5.10
Date: Wed, 20 May 2026 15:32:49 +0000
Message-ID: <522259.c4499982902@nixpkgs.nixlore.dev>
In-Reply-To: <522259@nixpkgs.nixlore.dev>
References: <522259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522259#issuecomment-4499982902
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a yarn hash mismatch because of the yarn-berry version difference between `master` and `release-25.11`.
```

error: hash mismatch in fixed-output derivation '/nix/store/ym35f8hsrif2q3hnzjf4dfmlpkxr9maa-offline.drv':
            likely URL: (unknown)
             specified: sha256-OFPwe0OqvJhbJuY6gVuQJB5dGE8q6IPrsfW9NK8oVPM=
                   got: sha256-GI8viCdSXY9u0sb8dV77CB0W47CtA7UJorL1bgasfzg=
         expected path: /nix/store/ng7d0xcd143qkr595wmf9rf1fw9sgcif-offline
              got path: /nix/store/s8a5mi8kp4bh4df3sq7hrpis6jg4df0m-offline
```
