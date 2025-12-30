From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Tue, 30 Dec 2025 15:04:06 +0000
Message-ID: <472800.r3618438012@nixpkgs.nixlore.dev>
In-Reply-To: <472800@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#pullrequestreview-3618438012
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Most of it LGTM, but there are a few minor issues.

And I also noticed that [yosys-slang/GitRevision](https://github.com/povik/yosys-slang/blob/master/cmake/GitRevision.cmake) appears to retrieve the revision via Git, but the packaging approach in this PR does not currently support that. It would be great if this could be supported.
