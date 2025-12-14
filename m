From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.sentencepiece 02.1: dependent packages fail with Error 139 on Darwin (checkPhase/importsCheckPhase)
Date: Sun, 14 Dec 2025 00:43:08 +0000
Message-ID: <466092.c3649993082@nixpkgs.nixlore.dev>
In-Reply-To: <466092@nixpkgs.nixlore.dev>
References: <466092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466092#issuecomment-3649993082
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On swig being a potential part of equation here: I don't think it is - bumping swig from 4.3.1 to 4.4.1 doesn't change anything because swig is not part of build environment for sentencepiece, or gguf. If I do the bump, Nix doesn't even try to build a new swig version.
