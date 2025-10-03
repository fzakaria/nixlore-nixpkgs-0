From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix venv creation
Date: Fri, 03 Oct 2025 04:40:07 +0000
Message-ID: <442540.c3364230873@nixpkgs.nixlore.dev>
In-Reply-To: <442540@nixpkgs.nixlore.dev>
References: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540#issuecomment-3364230873
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix how we wrap python executable with extra makeWrapperArgs "--inherit-argv0" do make sense for creating python-venv. I will not change how we wrap other python scripts in $out/bin. This approach minimizes the risk of regressions and reduces potential obstacles to moving this PR forward.
