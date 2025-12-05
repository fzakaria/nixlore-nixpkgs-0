From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: fix cross-build
Date: Fri, 05 Dec 2025 03:16:20 +0000
Message-ID: <467142.r3542937285@nixpkgs.nixlore.dev>
In-Reply-To: <467142@nixpkgs.nixlore.dev>
References: <467142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467142#pullrequestreview-3542937285
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i didn't try running the result, but `pkgsCross.aarch64-multiplatform.prometheus` _looks_ correct, and the non-cross compiled `prometheus` is bit-for-bit unchanged. LGTM, especially if you consider the code suggestions 👍
