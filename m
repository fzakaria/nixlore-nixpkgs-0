From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 14:26:14 +0000
Message-ID: <445447.c3390459172@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3390459172
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hey you need to updated cmake to 4 in your project **because Nix said so**

They don't need to upgrade to cmake 4, nixpkgs is bumping the minimum version to 3.10 (that's from 2017),  3.5 is from 2016, so in most of the cases is just that someone copied the CMakeLists.txt from an older project.
