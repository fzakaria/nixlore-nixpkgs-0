From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qelectrotech
Date: Sat, 20 Jun 2026 22:20:26 +0000
Message-ID: <532690.c4760152655@nixpkgs.nixlore.dev>
In-Reply-To: <532690@nixpkgs.nixlore.dev>
References: <532690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532690#issuecomment-4760152655
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer!
But adding `kdePackages` to the inputs and
`kdePackages.kwidgetsaddons` to `buildInputs` (which a few other packages do) does not change the error
Adding `kdePackages.kwidgetsaddons.dev` to `buildInputs` also does not change the error.

I think because QET requires KF5 and the other packages using `kdePackages.kwidgetsaddons` are Qt6?
