From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seamonkey: init at 2.53.23
Date: Wed, 01 Jul 2026 14:12:12 +0000
Message-ID: <510712.rc3506615913@nixpkgs.nixlore.dev>
In-Reply-To: <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
References: <510712@nixpkgs.nixlore.dev> <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510712#discussion_r3506615913
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seamonkey/package.nix b/pkgs/by-name/se/seamonkey/package.nix

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
Required for new packages. (didn't notice earlier)
