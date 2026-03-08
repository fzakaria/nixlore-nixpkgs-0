From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.composable_kernel: fix gfx906 only failure
Date: Sun, 08 Mar 2026 06:20:49 +0000
Message-ID: <495648.c4018458839@nixpkgs.nixlore.dev>
In-Reply-To: <495648@nixpkgs.nixlore.dev>
References: <495648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495648#issuecomment-4018458839
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swapped to a much simpler solution with `--offload-host-only`.

edit: Which just transmutes it into a different runtime failure. `undefined symbol: __hip_fatbin_5c4a7232de4281cd`
