From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Git v3 breaking changes planning
Date: Fri, 09 Oct 2026 09:55:48 +0000
Message-ID: <567918.c6078611449@nixpkgs.nixlore.dev>
In-Reply-To: <567918@nixpkgs.nixlore.dev>
References: <567918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567918#issuecomment-6078611449
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc git v3 will default new repos to sha-256, now we really need a solution to flakes not supporting sha-256 https://github.com/NixOS/nix/issues/9980

progress:
* waiting on libgit2 v2.0, which will build with sha-256 support by default, the [first release candidate is out](https://github.com/libgit2/libgit2/releases/tag/v2.0.0-rc.1)
* cppnix got the ability to [read local sha-256 flakes](https://github.com/NixOS/nix/pull/16349) in 2.35.3
