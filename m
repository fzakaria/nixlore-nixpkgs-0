From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pond: init at 0-unstable-2025-01-03
Date: Wed, 16 Sep 2026 20:01:06 +0000
Message-ID: <560094.rc4030238258@nixpkgs.nixlore.dev>
In-Reply-To: <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
References: <560094@nixpkgs.nixlore.dev> <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560094#discussion_r4030238258
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pond/package.nix b/pkgs/by-name/po/pond/package.nix

```suggestion
    description = "Software that simulates a little pond";
    mainProgram = "pond";
```
Adjusted meta.description to follow [Nixpkgs guidelines](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description) (no leading article) and added mainProgram for nix run support:
