From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: update dependency
Date: Fri, 21 Nov 2025 13:13:39 +0000
Message-ID: <462542.c3562980100@nixpkgs.nixlore.dev>
In-Reply-To: <462542@nixpkgs.nixlore.dev>
References: <462542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462542#issuecomment-3562980100
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
importlib.metadata.PackageNotFoundError: No package metadata was found for pygobject
```

This error clearly stated that `python3Packages.pygobject3` is missing.

```
PyInstaller.exceptions.ImportErrorWhenRunningHook: ERROR: Failed to import module __PyInstaller_hooks_0_gi required by hook for module /nix/store/3mv8lig2zl8zq6sn9vrby849vqy9jybn-python3.13-pyinstaller-6.15.0/lib/python3.13/site-packages/PyInstaller/hooks/hook-gi.py. Please check whether module __PyInstaller_hooks_0_gi actually exists and whether the hook is compatible with your version of /nix/store/3mv8lig2zl8zq6sn9vrby849vqy9jybn-python3.13-pyinstaller-6.15.0/lib/python3.13/site-packages/PyInstaller/hooks/hook-gi.py: You might want to read more about hooks in the manual and provide a pull-request to improve PyInstaller.
```

`gobject-introspection` is missing.
