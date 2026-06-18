From: "nartannt" <nartannt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lean4: System.Platform.target is not set
Date: Thu, 18 Jun 2026 12:54:31 +0000
Message-ID: <532353.c4742127588@nixpkgs.nixlore.dev>
In-Reply-To: <532353@nixpkgs.nixlore.dev>
References: <532353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532353#issuecomment-4742127588
X-GitHub-Login: nartannt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using clang instead of gcc is not an option, it's possible to change the `--print-target-triple`line in the `CMakeLists` to use clang just for setting the variable. It's not very elegant but I've tried it and the `System.Platform.target` variable is correctly set now.
