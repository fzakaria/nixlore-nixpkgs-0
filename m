From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cimg: 3.6.3 -> 3.7.6
Date: Tue, 23 Dec 2025 10:20:58 +0000
Message-ID: <463897.c3686078040@nixpkgs.nixlore.dev>
In-Reply-To: <463897@nixpkgs.nixlore.dev>
References: <463897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463897#issuecomment-3686078040
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
error: hash mismatch in fixed-output derivation '/nix/store/5kchsgjrnfbagdjy1b9j4chykqrfr2in-source.drv':                                                                                                                                    
        likely URL: (unknown)                                                                                                                                                                                                                
         specified: sha256-CgO14D6I4hpi89uvytKPWo7jUb3Op2wa488yBYihCFs=                                                                                                                                                                      
            got:    sha256-pZAoKEj2a4F33YBpVwUFVGVlwKEJa/WCmuAJylcNvP0=                                                                                                                                                                      
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463897`
Commit: `0e2b8f0154c9eb6afc935729cd438ffcc1020a88`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- ansel
- cimg
- cimg.doc
- darktable
- gimp-with-plugins
- gimp-with-plugins.man
- gimp2-with-plugins
- gimp2-with-plugins.man
- gimp2Plugins.gmic
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- openroad
- phash
- photoprism
