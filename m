From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udp2raw: fix runtime error
Date: Sun, 29 Nov 2026 11:37:33 +0000
Message-ID: <583005.rc4731217861@nixpkgs.nixlore.dev>
In-Reply-To: <583005.rc4731211387@nixpkgs.nixlore.dev>
References: <583005@nixpkgs.nixlore.dev> <583005.rc4731211387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583005#discussion_r4731217861
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp2raw/package.nix b/pkgs/by-name/ud/udp2raw/package.nix

```suggestion
    "cc_local=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
```
