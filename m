From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.libplasma
Date: Wed, 05 Nov 2025 15:27:11 +0000
Message-ID: <458839.c3491892147@nixpkgs.nixlore.dev>
In-Reply-To: <458839@nixpkgs.nixlore.dev>
References: <458839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458839#issuecomment-3491892147
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so sure: for example the hydra-built `libplasmaextracomponentsplugin.so` has a `_ZN17QJSPrimitiveValue8toStringEd` symbol while my locally-built one doesn't refer to `JSPrimitiveValue8toStringEd` anywhere
