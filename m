From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Tue, 06 Jan 2026 01:48:06 +0000
Message-ID: <457703.c3712779760@nixpkgs.nixlore.dev>
In-Reply-To: <457703@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703#issuecomment-3712779760
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated this to remove the backport (as staging now has newer coreutils with the patch), and reduced it simply to disabling `singleBinary` on Darwin.
