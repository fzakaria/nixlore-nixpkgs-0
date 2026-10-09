From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: shaka-packager
Date: Fri, 09 Oct 2026 11:18:18 +0000
Message-ID: <571536.c6079811340@nixpkgs.nixlore.dev>
In-Reply-To: <571536@nixpkgs.nixlore.dev>
References: <571536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571536#issuecomment-6079811340
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out this is not the only incompatibility with C++20. However, simply forcing it to C++17 (which upstream targets) also breaks the build as nixpkgs abseil (in either version) is built for C++20. The best path forward is likely proposing a patch upstream to make shaka-packager C++20 compatible.
