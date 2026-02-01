From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Sun, 01 Feb 2026 18:05:36 +0000
Message-ID: <484145.c3831631204@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145#issuecomment-3831631204
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, we should deprecate both `winePackages` and `wineWowPackages` because they depend on 32-bit libraries, which is no longer preferred upstream. I assume we should want to keep `wine64Packages` separate from `wineWow64Packages` for users who don’t need to run 32-bit applications.
