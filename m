From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 18 Feb 2026 00:45:42 +0000
Message-ID: <433247.c3917843634@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3917843634
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi no worries on the delay, thanks for cleaning the work up!

> I guess opencascade-occt 7.9.3 will have long term support (occt 8.0 is on the horizon so we will have both 7.9 and 8.0 for a long time). So it looks better we build cadquery-ocp based on occt 7.9.3. Further work needs to be done for cq-editor and build123d to valid the functionality of ocp-7.9.3 built on https://github.com/NixOS/nixpkgs/pull/491280.

In this case, would you like to wait for official occt 7.9.3 support in build123d before we continue? I'm honestly not too enthused about the prospect of tracking down regressions with 7.9.3 given that we're already having weird issues with the test suite in 7.8.1.
