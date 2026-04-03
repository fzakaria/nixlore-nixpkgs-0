From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Fri, 03 Apr 2026 23:05:33 +0000
Message-ID: <506426.c4185537927@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#issuecomment-4185537927
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various other `docling` packages are failing since they include a runtime check for docling-parse < 5.

Since nixpkgs was already at 5.0.0, it doesn't seem like the failure is caused by this change here either, but in any case the correct follow-up step would be to bump those packages as well, including docling 2.84.0.
