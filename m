From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tola: 0.8.0 -> 0.8.1
Date: Wed, 21 Oct 2026 14:32:16 +0000
Message-ID: <576712.c6318619215@nixpkgs.nixlore.dev>
In-Reply-To: <576712@nixpkgs.nixlore.dev>
References: <576712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576712#issuecomment-6318619215
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure seems to be sandbox related, so it needs `__darwinAllowLocalNetworking = true;` and probably needs to skip tests that failed with `unable to start FSEvent stream` on darwin.
