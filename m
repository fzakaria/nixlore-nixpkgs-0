From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sat, 06 Sep 2025 20:21:02 +0000
Message-ID: <433247.c3263183471@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3263183471
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like cadquery-ocp-7.8 use the wrong rev of submodule pywrap, there's an additional patches backported from 7.9. I prefer to package cadquery-ocp-7.9 (or use the unstable commit) instead. ~~However, as the python binding of occt, cadquery 7.9 might require opencascade-occt 7.9. So we need to bump opencascade-occt version to 7.9 first. Then package cadquery-ocp-7.9.~~ cadquery-ocp-7.9 build with occt-7.8.
