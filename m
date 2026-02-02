From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tts: broken due to breaking change in transformers dependency
Date: Mon, 02 Feb 2026 02:17:34 +0000
Message-ID: <480827.c3832566749@nixpkgs.nixlore.dev>
In-Reply-To: <480827@nixpkgs.nixlore.dev>
References: <480827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480827#issuecomment-3832566749
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So from what I can gather, I was attempting to update the package .nix file to use the latest version, but when I do that, it complains about ko-speech-tools being missing, which doesn't have a Nix package. So I tried making a package for that, and it gives me an error on the lines of "Backend 'uv_build' is not available.".

If anyone here wants to take a crack at it, here's some files. IIRC, from some reading afterwards, you need to use a Nix flake called uv2nix for Python projects using the uv package manager, but I think that's a little bit above my paygrade.

[tts-package.txt](https://github.com/user-attachments/files/24998588/tts-package.txt)
[ko-speech-tools-package.txt](https://github.com/user-attachments/files/24998591/ko-speech-tools-package.txt)
