From: "Dslyexiac" <Dslyexiac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomachine-client: hash mismatch
Date: Mon, 10 Aug 2026 02:20:21 +0000
Message-ID: <550535.c5235193034@nixpkgs.nixlore.dev>
In-Reply-To: <550535@nixpkgs.nixlore.dev>
References: <550535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550535#issuecomment-5235193034
X-GitHub-Login: Dslyexiac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this, and unfortunately it seems NoMachine has totally cancelled their free plan downloads (which this package relies on). The package would have to use an earlier archived version from a third-party source, and I seriously doubt that would happen on the official nixpkgs repo. All download links to free versions get Error 301 Moved Permanently when using `curl`, which is what's resulting in this hash mismatch error.

What do you think @Bad3r @austinbutler
