From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Fri, 27 Nov 2026 21:59:21 +0000
Message-ID: <562711.c7228928962@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-7228928962
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a go with trying to get it working on `aarch64-darwin` and the furthest I got was trying to download xcode to figure out code signing to realize that you need an apple account for that

I would **love** for someone who actually daily drives macos and knows a thing or two to pick this up, I'm gonna leave all the darwin-specific code and that commented out platform there

I did find a godot (not godot-mono) package that's in nixpkgs (without darwin support) which in upstream does have CI that has macos builds: https://github.com/Orama-Interactive/Pixelorama/blob/master/.github/workflows/release.yml#L168-L169

it does some weird fuckery by building a zip instead of a binary, unzipping that and signing the real binary inside and then building a dmg out of that which I believe isn't fit for a nix package? but once again I know poop about shit in darwin land so I'm gonna leave it for someone better equipped for this
