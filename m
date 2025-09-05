From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Fri, 05 Sep 2025 01:51:10 +0000
Message-ID: <433247.r3187707840@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#pullrequestreview-3187707840
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with python3Packages.{trianglesolver,lib3mf}. They are easy to verify and get merged by other commiter if moved to a seperate PR.

The main argument is about building python3Packages.cadquery-ocp.
The recipe has two intermediate derivation and additional source from [ocp-build-system](https://github.com/CadQuery/ocp-build-system). I think we should refine python3Packages.cadquery-ocp in a seperate PR.
