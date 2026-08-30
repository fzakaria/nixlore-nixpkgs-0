From: "KiKoS0" <KiKoS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inngest: use upstream release binaries
Date: Sun, 30 Aug 2026 19:53:24 +0000
Message-ID: <557842.c5470902664@nixpkgs.nixlore.dev>
In-Reply-To: <557842@nixpkgs.nixlore.dev>
References: <557842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557842#issuecomment-5470902664
X-GitHub-Login: KiKoS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GraysonTinker I’m on the Inngest team, so I can clarify the intent here: the future-license grant applies per version. Each release becomes available under Apache-2.0 three years after that version is published. The repository having existed since 2021 therefore does not make the current release Apache-2.0; it remains SSPL today.

Separately, we intend to eventually make the then-current version available under Apache-2.0 as well. At that point, we will switch the Nixpkgs package back to building from source.
