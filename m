From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate boot.cleanTmpDir?
Date: Fri, 22 Sep 2023 19:58:00 +0000
Message-ID: <96753.c1731969076@nixpkgs.nixlore.dev>
In-Reply-To: <96753@nixpkgs.nixlore.dev>
References: <96753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96753#issuecomment-1731969076
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos this file exists in nixos os by default in /etc/tmpfiles.d/tmp.conf, even if config.boot.cleanTmpDir is set. it must be tested if this actually applies by creating random file and looking into it after 10 days.
> 
> if the file is gone, then "config.boot.cleanTmpDir" is indeed irrelevant.

@cx405 
Any news on whether tests showed that the setting is irrelevant?
