From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.9.6 -> 0.4.9.7
Date: Thu, 07 May 2026 15:31:42 +0000
Message-ID: <517411.c4398520225@nixpkgs.nixlore.dev>
In-Reply-To: <517411@nixpkgs.nixlore.dev>
References: <517411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517411#issuecomment-4398520225
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this release had a minor bug in CI where the fallback directories list would not be populated, so all clients would directly bootstrap against the directory authorities. By my understanding, this should not affect visible client behavior but *would* place undue load on the network. Fix is up at #517728.
