From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Sun, 15 Nov 2026 15:26:20 +0000
Message-ID: <587727.rc4578997828@nixpkgs.nixlore.dev>
In-Reply-To: <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev> <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#discussion_r4578997828
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-desktop/package.nix b/pkgs/by-name/mo/morphe-desktop/package.nix

```suggestion
      ln -s "$jar" "$out/share/morphe-desktop/$(stripHash "$jar")"
```
Changing this to `ln -s` saves some space, and `stripHash` is the standard way of doing this.
