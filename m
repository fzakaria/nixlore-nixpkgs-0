From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapv: 0.2.1.2 -> 0.2.1.3
Date: Fri, 08 May 2026 19:13:06 +0000
Message-ID: <514552.c4409158589@nixpkgs.nixlore.dev>
In-Reply-To: <514552@nixpkgs.nixlore.dev>
References: <514552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514552#issuecomment-4409158589
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the current build failure for the following packages on `aarch64-darwin`:

- `python313Packages.av`
- `python314Packages.av`
- `chromaprint`

ZHF: #516381
