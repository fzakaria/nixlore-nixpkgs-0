From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vulkan-validation-layers
Date: Fri, 10 Jul 2026 12:12:21 +0000
Message-ID: <540288.c4935128335@nixpkgs.nixlore.dev>
In-Reply-To: <540288@nixpkgs.nixlore.dev>
References: <540288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540288#issuecomment-4935128335
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    (final: prev: {
      vulkan-validation-layers = prev.vulkan-validation-layers.overrideAttrs (old: {
        cmakeFlags = [
          "-DUPDATE_DEPS=OFF"
        ]
        ++ old.cmakeFlags;
      });
    })
```
workaround for anyone searching for this
