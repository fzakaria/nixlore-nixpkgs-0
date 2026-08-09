From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Sun, 09 Aug 2026 16:23:13 +0000
Message-ID: <550828.rc3744443163@nixpkgs.nixlore.dev>
In-Reply-To: <550828.r4891848106@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.r4891848106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r3744443163
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glci/update.sh b/pkgs/by-name/gl/glci/update.sh

I don't think we need this. This package seems trivial enough that a simple:
```nix
passthru.updateScript = nix-update-script { };
```

should suffice I would think.
