From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lunasvg, plutosvg, plutovg: Add module testers and cmake config options
Date: Thu, 24 Jul 2025 16:12:21 +0000
Message-ID: <428096.c3114056764@nixpkgs.nixlore.dev>
In-Reply-To: <428096@nixpkgs.nixlore.dev>
References: <428096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428096#issuecomment-3114056764
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are failing right now on master
- python312Packages.pysdl3
- python312Packages.pysdl3.dist
- python313Packages.pysdl3
- python313Packages.pysdl3.dist
- tauon
- tauon.dist

They are fixed in staging, and are broken on master due to a broken `libavif-config.cmake` file that is generated.
