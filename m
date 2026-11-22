From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20260107.1 -> 20260817.0
Date: Sun, 22 Nov 2026 10:38:13 +0000
Message-ID: <559122.c7077920484@nixpkgs.nixlore.dev>
In-Reply-To: <559122@nixpkgs.nixlore.dev>
References: <559122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559122#issuecomment-7077920484
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a big deal, but something I noticed: `abseil` pulls in `gtest` for a runtime input. Is this required? Or should the runtime chain be broken?

Fixed by #574408.
