From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qelectrotech
Date: Sat, 20 Jun 2026 23:24:49 +0000
Message-ID: <532690.c4760288308@nixpkgs.nixlore.dev>
In-Reply-To: <532690@nixpkgs.nixlore.dev>
References: <532690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532690#issuecomment-4760288308
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(keeping `kdePackages` added to the inputs and)
adding `kdePackages.plasma5support` to `buildInputs` (both with and without `kdePackages.kwidgetsaddons` or `kdePackages.kwidgetsaddons.dev`)
results in
```
Error: detected mismatched Qt dependencies:
    /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0
    /nix/store/r5n68l3iwrlzfl9vcpdig8ynrh96pzja-qtbase-5.15.18-dev
```

(the description “Support components for porting from KF5/Qt5 to KF6/Qt6” didn't sound that likely to work, but figured it was worth a go)
