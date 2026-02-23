From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat
Date: Mon, 23 Feb 2026 06:59:02 +0000
Message-ID: <491419.c3943025649@nixpkgs.nixlore.dev>
In-Reply-To: <491419@nixpkgs.nixlore.dev>
References: <491419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491419#issuecomment-3943025649
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked! But why is this option required?
```nix
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
            config.allowUnsupportedSystem = false;
          };
```

Typically you wouldn't want to allow an unsupported system, right? This is the only change I made.
