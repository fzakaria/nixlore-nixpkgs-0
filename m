From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: gate Widevine handling on a widevineSupport flag
Date: Tue, 28 Jul 2026 19:49:57 +0000
Message-ID: <546023.c5108950452@nixpkgs.nixlore.dev>
In-Reply-To: <546023@nixpkgs.nixlore.dev>
References: <546023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546023#issuecomment-5108950452
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But there is currently no other `mkChromiumDerivation` consumer with `enable_widevine = true` in nixpkgs that would need this.
