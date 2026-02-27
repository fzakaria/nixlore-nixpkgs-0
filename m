From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl: fails to build due to src download being unavailable
Date: Fri, 27 Feb 2026 21:38:51 +0000
Message-ID: <473244.c3975213755@nixpkgs.nixlore.dev>
In-Reply-To: <473244@nixpkgs.nixlore.dev>
References: <473244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473244#issuecomment-3975213755
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, incorrect. The URL provides a zip which doesn't match the sha-256 so it doesn't work.

> Temporary fix (not sure why it isn't already being used by derivation)
> 
> ```
> curl -O https://web.archive.org/web/20190526190814/http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip
> nix store add --mode flat --hash sha256 ./SRB5.0_linux64.zip
> ```
> 
> Build will continue once the file is in the nix store. Pulled the URL from the derivation itself.
