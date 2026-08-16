From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing: migrate to remove PCRE usage
Date: Sun, 16 Aug 2026 10:27:00 +0000
Message-ID: <553268.c5306960904@nixpkgs.nixlore.dev>
In-Reply-To: <553268@nixpkgs.nixlore.dev>
References: <553268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553268#issuecomment-5306960904
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes as far as i can tell the main thing is to print any txt file, im happy to remove the pcre dependency here completely if thats the correct direction 

I think the counterargument is not much of an argument since this is true for the current pcre txt file as well.   

The risk i see is that the `robots.txt` is significantly smaller and shorter in length.
