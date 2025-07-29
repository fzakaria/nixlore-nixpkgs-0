From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade help nixos-25.05, "do not use python3..."
Date: Tue, 29 Jul 2025 08:17:26 +0000
Message-ID: <429294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429294
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a python environment which in the past i built with 

```
{python3, ...}:

... 

env = (python3.withPackages (pypkgs: with pypkgs; [
      pyyaml
    ]));

...
```



on 25.05 however I get the error:

```
do not use python3 when building Python packages, use the generic python parameter instead
```

but when I use `python` instead of `python3`, nix will use python 2.7 (and complain it is deprecated). How do I create a python3 environment?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429294
