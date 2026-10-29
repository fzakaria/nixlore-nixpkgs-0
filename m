From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Thu, 29 Oct 2026 06:26:57 +0000
Message-ID: <576266.c6489628272@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6489628272
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 23\. Question here: Is this only supposed to affect linux 7.3 or also 6.18? Not sure if that should be a separate bug to this one.

The reason why the build fails is https://github.com/NixOS/nixpkgs/pull/571181 and since this was merged, the build failure happens regardless of 6.18 or 7.3. I'm really eager for the fix being merged. Tried to craft an overalay from PR https://github.com/NixOS/nixpkgs/pull/577948 but I wasn't succesfull with it.
