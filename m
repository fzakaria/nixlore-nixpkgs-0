From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix patches urls
Date: Mon, 22 Dec 2025 19:57:35 +0000
Message-ID: <473324.rc2641074088@nixpkgs.nixlore.dev>
In-Reply-To: <473324.patch.746327570e97@nixpkgs.nixlore.dev>
References: <473324@nixpkgs.nixlore.dev> <473324.patch.746327570e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473324#discussion_r2641074088
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix

Does this URL even work?  When I try it I get back HTML.  Do we perhaps instead want the following?  (With "id_" added after the timestamp.)

```suggestion
      url = "https://web.archive.org/web/20230106200319id_/https://sources.debian.org/data/main/u/unzip/6.0-27/debian/patches/28-cve-2022-0529-and-cve-2022-0530.patch";
```
