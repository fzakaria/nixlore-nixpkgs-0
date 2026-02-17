From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Tue, 17 Feb 2026 04:48:25 +0000
Message-ID: <433247.c3912260512@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3912260512
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tnytown Sorry for late review, I made a separate draft pr following the build logic of your work: https://github.com/NixOS/nixpkgs/pull/491280. You can take that draft pr as my advice for change. I prefer the latest 7.9.3.1 release cause we need not patch ocp.toml / pywrap, though ocp-7.9.3.1 is not yet compatible with build123d-0.10.0 or cq-editor. 

I guess opencascade-occt 7.9.3 will have long term support (occt 8.0 is on the horizon so we will have both 7.9 and 8.0 for a long time). So it looks better we build cadquery-ocp based on occt 7.9.3. Further work needs to be done for cq-editor and build123d to valid the functionality of ocp-7.9.3 built on https://github.com/NixOS/nixpkgs/pull/491280.
