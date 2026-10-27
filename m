From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 9 - 2026-10-16
Date: Tue, 27 Oct 2026 11:38:44 +0000
Message-ID: <575490.c6440955458@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490#issuecomment-6440955458
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- imageio failure probably has to do with the pillow 13 upgrade, reproduced by [upstream CI](https://github.com/imageio/imageio/actions/runs/39874773774/job/120157584788) in https://github.com/imageio/imageio/pull/1248
- openapi-core: https://github.com/NixOS/nixpkgs/pull/579624
