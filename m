From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libapparmor: fix cross compilation
Date: Sun, 04 Jan 2026 16:03:10 +0000
Message-ID: <476808.c3708208276@nixpkgs.nixlore.dev>
In-Reply-To: <476808@nixpkgs.nixlore.dev>
References: <476808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476808#issuecomment-3708208276
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this specifically caused by the use of `python3Packages = self` or is it because of the `toPythonModule` without `callPackage`?
In any case i think this could be apply to other packages
