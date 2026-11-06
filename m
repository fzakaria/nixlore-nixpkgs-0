From: "tallesCoelho" <tallesCoelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 6.6.2.0 -> 6.7.0.3
Date: Fri, 06 Nov 2026 13:12:41 +0000
Message-ID: <583699.c6685632728@nixpkgs.nixlore.dev>
In-Reply-To: <583699@nixpkgs.nixlore.dev>
References: <583699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583699#issuecomment-6685632728
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 6.7 release uses [SDK 10.21](https://github.com/meganz/sdk/releases/tag/v10.21.0), which adds experimental WebSocket-based uploads. Since this package depends on a `curl` build without WebSocket support, the update breaks the app. I'll close this PR and open a new one that disables the feature, since it's still experimental.
