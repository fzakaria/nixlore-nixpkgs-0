From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/torsocks: do not enable when tor client functionality is used
Date: Tue, 02 Sep 2025 16:10:44 +0000
Message-ID: <426419.rc2316561340@nixpkgs.nixlore.dev>
In-Reply-To: <426419.patch.ba087392f762@nixpkgs.nixlore.dev>
References: <426419@nixpkgs.nixlore.dev> <426419.patch.ba087392f762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426419#discussion_r2316561340
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -89,6 +89,8 @@
>  
>  - The `services.siproxd` module has been removed as `siproxd` is unmaintained and broken with libosip 5.x.
>  
> +- `services.tor.torsocks.enable` no longer defaults to true if tor and tor client functionality is enabled.

```suggestion
- `services.tor.torsocks.enable` no longer defaults to true if Tor and Tor client functionality is enabled.
```
a nitpick
