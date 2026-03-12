From: "xTrayambak" <xTrayambak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimlsp: 0.4.6 -> 0-unstable-09-02-2026
Date: Thu, 12 Mar 2026 05:34:11 +0000
Message-ID: <499120.c4044106269@nixpkgs.nixlore.dev>
In-Reply-To: <499120@nixpkgs.nixlore.dev>
References: <499120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499120#issuecomment-4044106269
X-GitHub-Login: xTrayambak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's currently an ongoing MR that's working on bumping `nim` to 2.2.8; from personal experience, I can tell you that `nimsuggest`-based tools tend to become very unstable every other version bump, which is why I pinned `nimlsp` to 2.0.0 instead of the latest available Nim version.

I believe #496960 should be merged first, and then we can consider this after some real testing.
