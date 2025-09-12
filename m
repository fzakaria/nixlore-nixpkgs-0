From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davfs2: broken due to neon 0.35.0 upgrade
Date: Fri, 12 Sep 2025 08:13:25 +0000
Message-ID: <442298.c3284236441@nixpkgs.nixlore.dev>
In-Reply-To: <442298@nixpkgs.nixlore.dev>
References: <442298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442298#issuecomment-3284236441
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.7.2 [added neon 35 support](https://savannah.nongnu.org/projects/davfs2):

```
[davfs 1.7.2 released](https://savannah.nongnu.org/news/?id=10808)
     posted by [alix82](https://savannah.nongnu.org/users/alix82), Tue 26 Aug 2025 04:45:40 PM UTC
Add support to libneon 34, 35
Increase buf read size to 64 (fixes read issue on linux 6.16)
Allow setting a mount password via DAVFS_PASSWORD
Introduce sync_on_lookup option (off by default)
Don't compress man pages
```
