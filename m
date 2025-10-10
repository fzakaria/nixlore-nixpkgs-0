From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.38.5 -> 1.41.2
Date: Fri, 10 Oct 2025 17:40:52 +0000
Message-ID: <440179.c3391468587@nixpkgs.nixlore.dev>
In-Reply-To: <440179@nixpkgs.nixlore.dev>
References: <440179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440179#issuecomment-3391468587
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$(nix-build -A moon)/bin/moonx --help
/nix/store/k42zxwm353la8krszyyiymfzz32vzd61-moon-1.38.5/bin/moonx: line 3: exec: moon: not found
```

@flemzord `moonx` needs to be wrapped to be usable outside of `environment.systemPackages`.

that's an existing bug though -- the update looks 👍
