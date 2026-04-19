From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: skip optional + ++ in evalOptionValue when no default
Date: Sun, 19 Apr 2026 12:35:33 +0000
Message-ID: <510028.c4275910938@nixpkgs.nixlore.dev>
In-Reply-To: <510028@nixpkgs.nixlore.dev>
References: <510028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510028#issuecomment-4275910938
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imperceptibly small change ([report](https://github.com/NixOS/nixpkgs/actions/runs/24413291375?pr=510028)), but let's leave it be.

When either side is the empty list, Nix short-circuits internally and will not allocate.
