From: "cbarlin" <cbarlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu27: init at 27.0.0
Date: Fri, 25 Sep 2026 07:07:57 +0000
Message-ID: <563815.c5828383900@nixpkgs.nixlore.dev>
In-Reply-To: <563815@nixpkgs.nixlore.dev>
References: <563815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563815#issuecomment-5828383900
X-GitHub-Login: cbarlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ramblurr Thanks for the review! 

I've fixed up those items and rebased onto `master`.

With regard to having to run:

```
nix build --impure --no-link --expr 'let pkgs = import ./. {}; in pkgs.zulu27.override { enableJavaFX = true; }'
```

Is it worth adding a package like `zulu27-javafx` that already has JavaFX enabled?
