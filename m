From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update the Omnissa Horizon Client to version 2026-08-24
Date: Sun, 06 Sep 2026 02:54:08 +0000
Message-ID: <551571.c5556473565@nixpkgs.nixlore.dev>
In-Reply-To: <551571@nixpkgs.nixlore.dev>
References: <551571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551571#issuecomment-5556473565
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to:
https://customerconnect.omnissa.com/downloads/details?downloadGroup=CART27FQ2_LIN_2606_TARBALL&productId=1616&rPId=119132

The tarball URL should be updated =>

```
src = fetchurl {
      url = "https://download3.omnissa.com/software/CART27FQ2_LIN_2606_TARBALL/Omnissa-Horizon-Client-2606-8.19.0-32216036411.x64.tar.gz";
      hash = "sha256:e64a5900f7a26384776bc5912cb8d62e77565c686aae0eeb0b877a101a02d80a";
    };
```

This is an older version:

```
src = fetchurl {
      url = "https://download3.omnissa.com/software/CART27FQ1_LIN_2603_TARBALL/Omnissa-Horizon-Client-Linux-2603-8.18.0-24120621798.tar.gz";
      hash = "sha256:acd30479cec91ee693bbd685880fa3834f3678f8dd336511bb9d732f134f71d7";
    };
```
