From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: fix build for Qt 6.10
Date: Tue, 28 Oct 2025 14:26:40 +0000
Message-ID: <456023.c3456780064@nixpkgs.nixlore.dev>
In-Reply-To: <456023@nixpkgs.nixlore.dev>
References: <456023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456023#issuecomment-3456780064
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for addressing the build issue; the changes look good to me. While running nixpkgs-review, the build initially failed with a 503 error when fetching the patch. The URL appears to be protected by [Anubis](https://github.com/TecharoHQ/anubis). After I opened the patch URL in my browser and passed the Anubis verification, the build completed successfully (likely because my IP was then whitelisted).

This could potentially cause build failures on Hydra as well, since it might not have access to the protected patch URL.
