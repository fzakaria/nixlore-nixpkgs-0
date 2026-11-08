From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: fix build with system aws-lc
Date: Sun, 08 Nov 2026 03:11:29 +0000
Message-ID: <584800.c6716556446@nixpkgs.nixlore.dev>
In-Reply-To: <584800@nixpkgs.nixlore.dev>
References: <584800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584800#issuecomment-6716556446
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the linked commit doesn't have anything to do with this. That commit only effects packages that use `buildRustCrate`, which is basically not used in-tree. 
44cddf92c432c6abfe193c88e705c5b3e9498a14
