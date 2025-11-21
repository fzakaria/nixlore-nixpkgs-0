From: "dbdbc" <dbdbc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nautilus: artifacts and crash after update to mesa 25.3.0, also affects other GTK4 applications
Date: Fri, 21 Nov 2025 11:05:40 +0000
Message-ID: <463220.c3562530418@nixpkgs.nixlore.dev>
In-Reply-To: <463220@nixpkgs.nixlore.dev>
References: <463220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463220#issuecomment-3562530418
X-GitHub-Login: dbdbc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge request fixes the problem for me. I assume this was the correct way to test it?
```
  hardware.graphics.package = pkgs.mesa.overrideAttrs (oldAttrs: {
    rev = "63d7ac51120f13287b47874f2120e8c2679e1ec8";
  });
```
