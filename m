From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: use system aws-lc
Date: Sun, 08 Nov 2026 19:04:06 +0000
Message-ID: <585012.r5819209873@nixpkgs.nixlore.dev>
In-Reply-To: <585012@nixpkgs.nixlore.dev>
References: <585012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585012#pullrequestreview-5819209873
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

upstream sources indeed look to depend on aws-lc via rustls, and the binary builds and runs fine (though i did not substantially test) on x86_64-linux. `ldd` also shows the right link. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
