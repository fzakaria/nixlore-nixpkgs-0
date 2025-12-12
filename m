From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.14.0 -> 0.15.0
Date: Fri, 12 Dec 2025 22:32:40 +0000
Message-ID: <468491.c3648374028@nixpkgs.nixlore.dev>
In-Reply-To: <468491@nixpkgs.nixlore.dev>
References: <468491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468491#issuecomment-3648374028
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI to other reviewers: this package is supposed to build for darwin but because of an issue in mlx dependency it doesn't build for aarch64-darwin. As a maintainer, I'd like to hold off this bump until we sort out the Darwin issue and can confirm that the bump doesn't break the platform. Please hold off merging it if possible. Thanks.
