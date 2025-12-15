From: "nilscrm" <nilscrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sv-lang: use wrapped versions of clang-tools
Date: Mon, 15 Dec 2025 15:34:33 +0000
Message-ID: <461994.c3656292852@nixpkgs.nixlore.dev>
In-Reply-To: <461994@nixpkgs.nixlore.dev>
References: <461994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461994#issuecomment-3656292852
X-GitHub-Login: nilscrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the slow response! #462747 actually solved part of the problem. However, it still didn't build correctly as cmake was falling back to the unwrapped version of `clang-scan-deps`. Passing in the `clang-tools` to the build inputs solves this.
