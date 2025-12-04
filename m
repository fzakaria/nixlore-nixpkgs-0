From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP: libxml is acting differently from upstream since PHP 8.4.14
Date: Thu, 04 Dec 2025 16:48:15 +0000
Message-ID: <467537.c3613194611@nixpkgs.nixlore.dev>
In-Reply-To: <467537@nixpkgs.nixlore.dev>
References: <467537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467537#issuecomment-3613194611
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not part of the php packaging team but I can reporduce this with:
```
php -v
PHP 8.3.28 (cli) (built: Nov 18 2025 22:17:16) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.3.28, Copyright (c) Zend Technologies
    with Zend OPcache v8.3.28, Copyright (c), by Zend Technologies
 ❯ php php_test.php 
windows-1252
```
Therefore I'm going to look at libxml2
