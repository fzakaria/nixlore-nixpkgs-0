From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.eero: init at 1.8.1
Date: Thu, 16 Jul 2026 03:58:14 +0000
Message-ID: <542367.rc3592540772@nixpkgs.nixlore.dev>
In-Reply-To: <542367.patch.844d254b632e@nixpkgs.nixlore.dev>
References: <542367@nixpkgs.nixlore.dev> <542367.patch.844d254b632e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542367#discussion_r3592540772
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/eero/package.nix b/pkgs/servers/home-assistant/custom-components/eero/package.nix

```suggestion
    "pypng"
    "pyqrcode"
```
Even though that package has not seen an update in 10 years I don't think a pin using `==` is a good idea.
