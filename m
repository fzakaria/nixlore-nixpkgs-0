From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.composable_kernel: fix gfx906 only failure
Date: Sun, 08 Mar 2026 19:45:36 +0000
Message-ID: <495648.c4019857451@nixpkgs.nixlore.dev>
In-Reply-To: <495648@nixpkgs.nixlore.dev>
References: <495648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495648#issuecomment-4019857451
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could force --offload-arch 90a when it otherwise would break due to selecting none. Very hacky and not upstreamable, better than building everything for two ISAs just to make CK happy.
