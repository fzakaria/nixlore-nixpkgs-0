From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: build from source
Date: Tue, 23 Sep 2025 21:57:18 +0000
Message-ID: <445474.c3325675886@nixpkgs.nixlore.dev>
In-Reply-To: <445474@nixpkgs.nixlore.dev>
References: <445474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445474#issuecomment-3325675886
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `fetchSubmodules` + `leaveDotGit` makes `fetchgit` unreproducible (#100498).
