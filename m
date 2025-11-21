From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: eval failure on aarch64-linux
Date: Fri, 21 Nov 2025 23:30:55 +0000
Message-ID: <463873.c3564982120@nixpkgs.nixlore.dev>
In-Reply-To: <463873@nixpkgs.nixlore.dev>
References: <463873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463873#issuecomment-3564982120
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems expected given

https://github.com/NixOS/nixpkgs/blob/e3b90fb7b1c58469b522faa2095706d59df2adb1/pkgs/by-name/aa/aapt/package.nix#L56-L59

You'll have to use `diffoscopeMinimal` for now
