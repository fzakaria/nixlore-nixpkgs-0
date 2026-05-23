From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns-vanity: init at 1.1.0
Date: Sat, 23 May 2026 04:09:44 +0000
Message-ID: <471617.rc3292055829@nixpkgs.nixlore.dev>
In-Reply-To: <471617.patch.3aab76557c5c@nixpkgs.nixlore.dev>
References: <471617@nixpkgs.nixlore.dev> <471617.patch.3aab76557c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471617#discussion_r3292055829
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns-vanity/package.nix b/pkgs/by-name/pk/pkdns-vanity/package.nix

we need structuredAttrs to pass ci

```suggestion
buildGoModule (finalAttrs: {
  __structuredAttrs = true;
  pname = "pkdns-vanity";
  version = "1.1.0";
```
