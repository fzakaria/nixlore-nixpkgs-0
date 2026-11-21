From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: adopt, fix darwin build
Date: Sat, 21 Nov 2026 04:35:02 +0000
Message-ID: <591085.r6002858732@nixpkgs.nixlore.dev>
In-Reply-To: <591085@nixpkgs.nixlore.dev>
References: <591085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591085#pullrequestreview-6002858732
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thanks! builds on x86_64-linux and aarch64-darwin, and diff looks reasonable based on that. sorry for the breakage, i saw "rebuild-darwin: 0" and just assumed it was linux-only, forgetting that it could be because of eval failures.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
