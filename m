From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.sentencepiece 02.1: dependent packages fail with Error 139 on Darwin (checkPhase/importsCheckPhase)
Date: Sat, 06 Dec 2025 03:54:38 +0000
Message-ID: <466092.c3619426994@nixpkgs.nixlore.dev>
In-Reply-To: <466092@nixpkgs.nixlore.dev>
References: <466092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466092#issuecomment-3619426994
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@sarahec](https://github.com/sarahec) what's the longer term fix beyond just disabling troves of packages that are unfortunate to pull it as a dependency? I see you mentioned a SWIG bug above, but the fix for it was included 4.4.0 and I see you said in the description update that bumping to 4.4.0 didn't help.
> 
> If not this, then do you have any other idea on what happens?

The sentencepiece devs require both the newer SWIG and to remove the emitted warnings, see https://github.com/google/sentencepiece/issues/1150 They haven't given a timeline, just "in the next release".
