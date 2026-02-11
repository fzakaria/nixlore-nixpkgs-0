From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Wed, 11 Feb 2026 20:10:44 +0000
Message-ID: <476425.c3886852456@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3886852456
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hustlerone It is possible to override locally, but don't use an overlay, that will rebuild everything. I think this is normally not required. See example [#470554 (comment)](https://github.com/NixOS/nixpkgs/pull/470554#issuecomment-3650510239)
> 
> Hopping #486732 will get into master soon, then will think about updating it to the current stable version.
> 
> https://nixpk.gs/pr-tracker.html?pr=486732
> 
> It seems to work for me. Suspend/resume is very much dodgy unless I disable the modem. I think this might be a kernel level issue though, not a modemmanager issue.

Usually using an overlay is the correct way. After all, GNOME also handles your modem.

Regarding S3, many modem + laptop configurations are... dodgy. The T480 is a bit funky regarding modems.
