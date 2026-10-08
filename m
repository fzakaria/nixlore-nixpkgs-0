From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] losslesscut: create a custom `updateScript`, 3.68.0 -> 3.69.0
Date: Thu, 08 Oct 2026 16:54:36 +0000
Message-ID: <541784.c6064844616@nixpkgs.nixlore.dev>
In-Reply-To: <541784@nixpkgs.nixlore.dev>
References: <541784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541784#issuecomment-6064844616
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `aarch64-darwin` build for this package has never been successful: https://hydra.nixos.org/job/nixpkgs/unstable/losslesscut.aarch64-darwin

I can set `meta.platforms = lib.platforms.linux;` in another commit if you prefer?
