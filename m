From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j: bump to java 25 & add update script
Date: Wed, 30 Sep 2026 06:27:36 +0000
Message-ID: <566103.rc4141442552@nixpkgs.nixlore.dev>
In-Reply-To: <566103.patch.cf164e2b68ed@nixpkgs.nixlore.dev>
References: <566103@nixpkgs.nixlore.dev> <566103.patch.cf164e2b68ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566103#discussion_r4141442552
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
> @@ -4,12 +4,14 @@
>    fetchurl,

```suggestion
  fetchurl,
  gitUpdater
```
