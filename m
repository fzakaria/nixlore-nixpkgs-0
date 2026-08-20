From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: unpin clang_18
Date: Thu, 20 Aug 2026 12:51:31 +0000
Message-ID: <554661.c5356130966@nixpkgs.nixlore.dev>
In-Reply-To: <554661@nixpkgs.nixlore.dev>
References: <554661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554661#issuecomment-5356130966
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn Interestingly, I don't really remember why this was pinned to version 18 at all, my original guess was that I maybe copied the version used in the [upstream Dockerfile](https://github.com/omnigres/omnigres/blob/master/Dockerfile#L27), but it's pinned to 16 in this case. Or maybe there was [a subset of their extensions](https://github.com/omnigres/omnigres/tree/4f03ed48fdee1f4c7b9bccccf20a643cdae1f371#building-a-subset-of-extensions) that somehow needed at least v18 to work.

@yrashk Do you remember anything about it?
