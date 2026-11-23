From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{26,27}: add function to check if internally-linked PIE is supported for platform
Date: Mon, 23 Nov 2026 13:43:40 +0000
Message-ID: <583379.r6022718253@nixpkgs.nixlore.dev>
In-Reply-To: <583379@nixpkgs.nixlore.dev>
References: <583379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583379#pullrequestreview-6022718253
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine in principle. i'll admit  i was originally thinking this should be a property of the platform, but it indeed looks like this is very liable to change version-to-version, so seems right to be a compiler property.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
