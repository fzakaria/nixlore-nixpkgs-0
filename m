From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyrsistent: 0.20.0 -> 0.21.0
Date: Fri, 27 Feb 2026 13:12:32 +0000
Message-ID: <489128.rc2864283011@nixpkgs.nixlore.dev>
In-Reply-To: <489128.patch.fb853a30fcd9@nixpkgs.nixlore.dev>
References: <489128@nixpkgs.nixlore.dev> <489128.patch.fb853a30fcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489128#discussion_r2864283011
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrsistent/default.nix b/pkgs/development/python-modules/pyrsistent/default.nix

```suggestion
  build-system = [ setuptools ];
```
See: https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters
