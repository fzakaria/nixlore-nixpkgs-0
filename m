From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qtvirtualkeyboard
Date: Sat, 30 Aug 2025 11:44:01 +0000
Message-ID: <436698.c3239209971@nixpkgs.nixlore.dev>
In-Reply-To: <436698@nixpkgs.nixlore.dev>
References: <436698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436698#issuecomment-3239209971
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems related to Javascript engine things: `Styles/libqtvkbstylesplugin.so` has a bunch of references to `JSManagedValue` in the hydra-built artifact, but not in my locally-built one. `libQt6VirtualKeyboardQml.so.6.9.1` and `libqtvkbcomponentsplugin.so` refer to `JSManagedValue` on both builds, though.
