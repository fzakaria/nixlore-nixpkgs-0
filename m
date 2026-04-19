From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdf-oxide: init at 0.3.32
Date: Sun, 19 Apr 2026 17:30:53 +0000
Message-ID: <510999.c4276438574@nixpkgs.nixlore.dev>
In-Reply-To: <510999@nixpkgs.nixlore.dev>
References: <510999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510999#issuecomment-4276438574
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's add the following to `pkgs/by-name/pd/pdf-oxide/package.nix`:
```nix
passthru = {
  python-bindings = python3Packages.pdf-oxide;
};
```
