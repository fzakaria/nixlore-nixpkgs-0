From: "aszenz" <aszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] phpExtensions.xdebug: 3.4.7 -> 3.5.1
Date: Tue, 17 Feb 2026 12:40:24 +0000
Message-ID: <491379.c3914493749@nixpkgs.nixlore.dev>
In-Reply-To: <491379@nixpkgs.nixlore.dev>
References: <491379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491379#issuecomment-3914493749
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdebug 3.4.7 (currently in release-25.11) does not build with PHP 8.5, which is already available in the branch:
```
checking for supported PHP version... configure: error: not supported. Need a PHP version >= 8.0.0 and < 8.5.0 (found 8.5.3)
```
xdebug 3.5.0 [introduced PHP 8.5 support](https://xdebug.org/announcements/2025-12-04), fixing this build failure.
