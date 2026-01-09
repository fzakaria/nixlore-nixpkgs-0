From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Fri, 09 Jan 2026 03:53:32 +0000
Message-ID: <437318.c3726980480@nixpkgs.nixlore.dev>
In-Reply-To: <437318@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#issuecomment-3726980480
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased onto master to resolve the merge conflict, and I also added `#include <cstdint>` to solve a strange compilation error (akin to #291419, but I don't know why the problem appeared only just now).
