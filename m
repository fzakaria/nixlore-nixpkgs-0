From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Fri, 16 Oct 2026 09:28:05 +0000
Message-ID: <570550.c6212447246@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6212447246
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the list and grabbed versions with an adaptation of the earlier posted script. I added version numbers to the issue body. A lot of the "unknown" fields are ones where either grabbing version data failed, or just loading the so failed already.

Of the ones where grabbing version worked, the problematic ones are:
* [ ] archipelago.out: **3.0.2**
* [ ] julia_112.out: **3.5.6**
* [ ] julia-bin.out: **3.5.6**
* [ ] julia.out: **3.5.6**
* [ ] pgsql-tools.out: **3.0.2**
* [ ] wasabibackend.out: **3.0.15**
* [ ] wasabiwallet.out: **3.0.15**

3.0.2 and 3.0.15 are both from September 2024 and unacceptable. 3.5.6 is slightly less bad, from April 2026.

`tor-browser` does in fact vendor openssl (we have a binary package), but that looks fine, it is actually currently *newer* than what we have in nixpkgs.

Stuff showing as 3.5.8 has a decent chance to just be the nixpkgs openssl, but there is no guarantee for that.
