From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catimg: use proper patch for cmake 4 compatibility
Date: Thu, 09 Oct 2025 09:51:47 +0000
Message-ID: <450222.c3385068369@nixpkgs.nixlore.dev>
In-Reply-To: <450222@nixpkgs.nixlore.dev>
References: <450222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450222#issuecomment-3385068369
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use fetchpatch instead of vendoring the patch file. Upstream wasn't merged when this PR was created, but they were more responsive than I expected.
