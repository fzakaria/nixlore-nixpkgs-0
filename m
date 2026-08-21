From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Fri, 21 Aug 2026 23:08:14 +0000
Message-ID: <552051.rc3834285060@nixpkgs.nixlore.dev>
In-Reply-To: <552051.rc3827345541@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev> <552051.rc3827345541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#discussion_r3834285060
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix

I'm pretty confused by this but it's not this patch, as dropping it doesn't resolve the problem for me. I can't seem to reproduce the error inside a `nix-shell --pure`, there the test runs fine, but it still dies on a `nix-build`. @b-rodrigues would you be able to test the build on your mac?
