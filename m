From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Fri, 24 Apr 2026 11:55:47 +0000
Message-ID: <513019.c4312937142@nixpkgs.nixlore.dev>
In-Reply-To: <513019@nixpkgs.nixlore.dev>
References: <513019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513019#issuecomment-4312937142
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m pretty sure it’s https://github.com/NixOS/nixpkgs/issues/208951 except `fish` has the bad signature.

I’m able to work around this problem locally by running `sudo codesign -s - -f <path to fish>/bin/*`. Unfortunately, the problem is hard to troubleshoot and appears to be an OS issue. IIRC it’s been reproduced with ld-prime, which is built by Apple.
