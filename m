From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: unbreak packages on darwin (4/8)
Date: Tue, 01 Dec 2026 16:51:36 +0000
Message-ID: <596122.c7318355023@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122#issuecomment-7318355023
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference if you want to include `slimevr-server` back on this PR, or for a later PR: https://github.com/NixOS/nixpkgs/blob/6e307b6b2f4e8b9950bc83f90a22cdf4cbc8b951/pkgs/by-name/pl/plantuml/package.nix#L68-L72

Gradle on darwin usually needs this + `__darwinAllowLocalNetworking = true;`
