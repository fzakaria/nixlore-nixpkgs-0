From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libldac-dec: wireplumber crashes when receiving ldac audio over bluetooth
Date: Fri, 24 Apr 2026 10:35:27 +0000
Message-ID: <511056.c4312518458@nixpkgs.nixlore.dev>
In-Reply-To: <511056@nixpkgs.nixlore.dev>
References: <511056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511056#issuecomment-4312518458
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is
```nix
services.pipewire.package = pkgs.pipewire.override { ldacBtDecodeSupport = true; }
```
Or 
```nix
services.pipewire.package = pkgs.pipewire.override { libldac-dec = null; }
```
fixes it?
