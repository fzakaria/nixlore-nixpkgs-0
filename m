From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.tensorrt: use 10.13.0 for linux-sbsa on CUDA 12
Date: Thu, 15 Jan 2026 08:44:09 +0000
Message-ID: <480232.r3664485346@nixpkgs.nixlore.dev>
In-Reply-To: <480232@nixpkgs.nixlore.dev>
References: <480232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480232#pullrequestreview-3664485346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, but I would add a comment in the derivation explaining why we ship a different version for `aarch64-linux`.
