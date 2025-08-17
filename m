From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tal-noisemaker: init at 5.0.6
Date: Sun, 17 Aug 2025 15:27:45 +0000
Message-ID: <426895.c3194457160@nixpkgs.nixlore.dev>
In-Reply-To: <426895@nixpkgs.nixlore.dev>
References: <426895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426895#issuecomment-3194457160
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @mrtnvgr you removed the meta attribute set. Could you please add it back?

```nix
meta = {
    description = "Virtual analog synthesizer";
    homepage = "https://tal-software.com/products/TAL-NoiseMaker";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ mrtnvgr ];
  };
```
