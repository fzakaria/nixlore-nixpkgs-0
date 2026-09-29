From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidwar: drop `-Werror` (gcc-16 fix)
Date: Tue, 29 Sep 2026 21:23:13 +0000
Message-ID: <568386.r5358627397@nixpkgs.nixlore.dev>
In-Reply-To: <568386@nixpkgs.nixlore.dev>
References: <568386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568386#pullrequestreview-5358627397
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally seems fine. since the last release was in 2015, it seems like we should expect this to keep breaking due to new compiler warnings in the future, so i agree dropping the blanket -Werror seems correct.
