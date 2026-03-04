From: "snhsish" <snhsish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-screenshots: init at 0.1.0
Date: Wed, 04 Mar 2026 13:04:42 +0000
Message-ID: <496538.c3997427089@nixpkgs.nixlore.dev>
In-Reply-To: <496538@nixpkgs.nixlore.dev>
References: <496538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496538#issuecomment-3997427089
X-GitHub-Login: snhsish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package is currently in `pkgs/applications/misc/better-screenshots/`. According to nixpkgs documentation, packages using `python3Packages.callPackage` cannot be placed in `pkgs/by-name/` (only `pkgs.callPackage` works there). Should I keep it in `applications/misc/` or is there another approach?
