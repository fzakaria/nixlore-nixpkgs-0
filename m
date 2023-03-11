From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate boot.cleanTmpDir?
Date: Sat, 11 Mar 2023 07:04:12 +0000
Message-ID: <96753.c1464846823@nixpkgs.nixlore.dev>
In-Reply-To: <96753@nixpkgs.nixlore.dev>
References: <96753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96753#issuecomment-1464846823
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos 
this file exists in nixos os by default in /etc/tmpfiles.d/tmp.conf, even if config.boot.cleanTmpDir is set.
it must be tested if this actually applies by creating random file and looking into it after 10 days.


if the file is gone, then "config.boot.cleanTmpDir" is indeed irrelevant.
