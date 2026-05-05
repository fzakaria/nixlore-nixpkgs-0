From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build with shiboken 6.11
Date: Tue, 05 May 2026 15:25:43 +0000
Message-ID: <516154.r4229446966@nixpkgs.nixlore.dev>
In-Reply-To: <516154@nixpkgs.nixlore.dev>
References: <516154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516154#pullrequestreview-4229446966
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds on Linux
  - The darwin failures are [not a regression](https://hydra.nixos.org/eval/1825051?filter=cutter&compare=1825035&full=) and caused by qtwebengine being broken on darwin
- Verified basic functionality of the binary on `x86_64-linux` (UI opens and seems to work fine)

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
