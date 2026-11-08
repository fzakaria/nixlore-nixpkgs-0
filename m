From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: 26.05 -> 26.11.1
Date: Sun, 08 Nov 2026 17:16:09 +0000
Message-ID: <583758.c6724549141@nixpkgs.nixlore.dev>
In-Reply-To: <583758@nixpkgs.nixlore.dev>
References: <583758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583758#issuecomment-6724549141
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that breakage is related to this PR. We didn't touch anything related to pyqt. Might be https://github.com/NixOS/nixpkgs/pull/584657 ? Could try to rebuild based on top of that. Either way, I'd probably not block this PR on that given that we have potential rce
