From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fmd-server: create new module
Date: Tue, 12 May 2026 13:23:10 +0000
Message-ID: <504348.c4430918219@nixpkgs.nixlore.dev>
In-Reply-To: <504348@nixpkgs.nixlore.dev>
References: <504348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348#issuecomment-4430918219
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I was simply not aware of RFC42.  However, the module already exposes most of the options that the FMD server offers (I will make it complete in a future PR), as the FMD server has a very small amount of such options: as of today, it has 15 options, 6 of which are useless if used with a reverse proxy (which is the recommended way to use this module).  Among those "useful", only one is not exposed, as I personally find it useless too.

I'm not sure what I should do.  Do you think it makes sense anyways to move to RFC42-like configuration?
