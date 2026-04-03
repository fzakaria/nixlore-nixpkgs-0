From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Fri, 03 Apr 2026 23:18:37 +0000
Message-ID: <506426.c4185570810@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#issuecomment-4185570810
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures are mostly due to bad dependencies. Next up:

- Update docling-ibm-models to satisfy upstream docling dependency
- Update docling, this should resolve most of the build failures
