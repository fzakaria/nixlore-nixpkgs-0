From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] apple-sdk: update darwinMinVersion to 14.0 and darwinSdkVersion to 14.4
Date: Fri, 23 Jan 2026 19:21:15 +0000
Message-ID: <447364.c3791928901@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364#issuecomment-3791928901
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a simple note: python3Packages.{fenics-dolfinx,netgen-mesher} is failing cause the test now run into SIGTRAP  after staging-next 2025-11-02 been merged into master. I am not sure if it is https://github.com/NixOS/nixpkgs/pull/447364 related.
While upstream ci build/test fenics-dolfinx on macos-15 successfully. 

But i appreciate the work to drop old sdk.
