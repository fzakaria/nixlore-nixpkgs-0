From: "jvasileff" <jvasileff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-full: 2.2.0 -> 2.3.0
Date: Fri, 30 Oct 2026 01:46:43 +0000
Message-ID: <569844.c6512920555@nixpkgs.nixlore.dev>
In-Reply-To: <569844@nixpkgs.nixlore.dev>
References: <569844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569844#issuecomment-6512920555
X-GitHub-Login: jvasileff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build with the patch, no problem, on macOS 27. It appears the failure was due to the github runner's auto-allocate-uids, and would likely also fail without the patch (i.e. 2.2.0 would fail with the same runner). The failing code hasn't changed.
