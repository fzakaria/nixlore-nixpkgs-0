From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix closing to the tray
Date: Wed, 04 Nov 2026 16:24:30 +0000
Message-ID: <583181.r5771856149@nixpkgs.nixlore.dev>
In-Reply-To: <583181@nixpkgs.nixlore.dev>
References: <583181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583181#pullrequestreview-5771856149
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMO this is not worth us patching. It is not a critical fix, is an upstream issue (not one with our packaging), upstream doesn’t consider it important enough for a minor release, and it should be in release in <2 weeks anyway.

Further, this is only backporting one part of a commit, and the wider implications of that are not clear (even if tests pass).
