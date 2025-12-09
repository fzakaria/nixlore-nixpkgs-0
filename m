From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Tue, 09 Dec 2025 13:51:55 +0000
Message-ID: <468565.c3632381962@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3632381962
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why use buildRustPackage? This doesn't look good. There is also a double packaging issue. Modifying the description violates the documentation requirements.

I used buildRustPackage to avoid importing rustc, cargo and rustPlatform. I have now reverted to the previous mkDerivation...
I do not get what the double packaging issue was.
Sorry about description modification, I did it because that was the most used among packages from other distros (I checked out on repology.org), but now I reverted the change to the original.
