From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add darwin support
Date: Thu, 26 Nov 2026 07:12:46 +0000
Message-ID: <584663.c7185213530@nixpkgs.nixlore.dev>
In-Reply-To: <584663@nixpkgs.nixlore.dev>
References: <584663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584663#issuecomment-7185213530
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would split it into two files and then just have it be `if stdenv.isDarwin then callPackage ./darwin.nix {}; else if stdenv.isLinux ...` etc

should also probably put linux in a seprate file as well like ./linux.nix.
