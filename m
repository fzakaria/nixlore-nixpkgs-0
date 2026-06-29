From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopToDarwinBundle: add fallback icon
Date: Mon, 29 Jun 2026 06:58:00 +0000
Message-ID: <536162.c4829795317@nixpkgs.nixlore.dev>
In-Reply-To: <536162@nixpkgs.nixlore.dev>
References: <536162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536162#issuecomment-4829795317
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there has already been some discussion [here](https://github.com/NixOS/nixpkgs/pull/510472) and [here](https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4255463416), so maybe the correct fix is to not add `1024x1024` as an additional size, but instead add a fallback directory to our list.
