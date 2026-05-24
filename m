From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: add fetchFromHuggingFace
Date: Sun, 24 May 2026 20:09:27 +0000
Message-ID: <506303.r4353341610@nixpkgs.nixlore.dev>
In-Reply-To: <506303@nixpkgs.nixlore.dev>
References: <506303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506303#pullrequestreview-4353341610
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code looks good to me. Thanks for adding proper testing.

This fetcher is leveraging HF's Git-LFS backend.
Can you remind be about the state of migration to their new xet _content-address_ backend?
Will the Git-LFS backend remained available in the long term? Are all models downloadable from the Git-LFS backend?

Thanks and well done for the implementation!
