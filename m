From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add darwin support
Date: Sat, 07 Nov 2026 20:02:17 +0000
Message-ID: <584663.c6712341317@nixpkgs.nixlore.dev>
In-Reply-To: <584663@nixpkgs.nixlore.dev>
References: <584663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584663#issuecomment-6712341317
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would split it into two files and then just have it be `if stdenv.isDarwin then callPackage ./darwin.nix {}; else if stdenv.isLinux ...` etc
