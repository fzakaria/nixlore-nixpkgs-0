From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix build on macOS
Date: Mon, 10 Aug 2026 06:44:19 +0000
Message-ID: <548463.c5236793782@nixpkgs.nixlore.dev>
In-Reply-To: <548463@nixpkgs.nixlore.dev>
References: <548463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548463#issuecomment-5236793782
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, ideally, `gettext` should be made unconditional. It was just that this PR introduces rebuilds under Linux, which hasn't been tested by anyone in this discussion yet, that created some uncertainty for me.
