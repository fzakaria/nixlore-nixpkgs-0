From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20260107.1 -> 20260817.0
Date: Sun, 13 Sep 2026 22:27:50 +0000
Message-ID: <559122.c5656596867@nixpkgs.nixlore.dev>
In-Reply-To: <559122@nixpkgs.nixlore.dev>
References: <559122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559122#issuecomment-5656596867
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a big deal, but something I noticed: `abseil` pulls in `gtest` for a runtime input. Is this required? Or should the runtime chain be broken?
