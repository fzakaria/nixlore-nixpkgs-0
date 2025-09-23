From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFlutterApplication equivilent that works like buildNpmPackage
Date: Tue, 23 Sep 2025 02:47:56 +0000
Message-ID: <427325.c3322170831@nixpkgs.nixlore.dev>
In-Reply-To: <427325@nixpkgs.nixlore.dev>
References: <427325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427325#issuecomment-3322170831
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the feature request.

I'm not sure I understand what's being asked here, though. We already do use the hashes straight from `pubspec.lock` (with the exception of Git dependencies, where the information is not available).

No preprocessing is required other than converting the YAML to JSON, which unfortunately cannot be solved without IFD (or some sort of parser written in Nix).

The linked _pub2nix_ is not related to the one in-tree. I didn't realise the name was taken... Oops!
