From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Tue, 06 Oct 2026 16:40:09 +0000
Message-ID: <539560.c6020936106@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-6020936106
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would we really rather let users use insecure packages to apply updates with their current config or pull from unstable rather than just update the package in a supported OS release? At this point it would be better to just use a Docker image instead of native nixpkgs to be more secure since we would actually get updates...

This is just terrible thinking.
