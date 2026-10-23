From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuna: init at 1.980
Date: Fri, 23 Oct 2026 22:37:14 +0000
Message-ID: <569190.rc4364795444@nixpkgs.nixlore.dev>
In-Reply-To: <569190.patch.435922ab1d26@nixpkgs.nixlore.dev>
References: <569190@nixpkgs.nixlore.dev> <569190.patch.435922ab1d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569190#discussion_r4364795444
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kuna/package.nix b/pkgs/by-name/ku/kuna/package.nix

I hadn’t hit this in my initial test runs, but some tests can race over process-wide environment variables. Nextest runs each test in its own process, avoiding those races. It also sped up test execution on my machine (4m51s → 3m05s, excluding compilation).
