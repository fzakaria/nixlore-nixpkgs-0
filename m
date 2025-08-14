From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Thu, 14 Aug 2025 18:05:08 +0000
Message-ID: <433710.c3189409643@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#issuecomment-3189409643
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it turns out that this doesn’t handle negative literals at all. Will fix soon.
