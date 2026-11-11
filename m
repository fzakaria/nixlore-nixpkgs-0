From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpupad: 3.4.1 -> 4.7.0
Date: Wed, 11 Nov 2026 20:01:31 +0000
Message-ID: <555353.c6805964746@nixpkgs.nixlore.dev>
In-Reply-To: <555353@nixpkgs.nixlore.dev>
References: <555353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555353#issuecomment-6805964746
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I'm not sure about merging all the new packages, could you save your changes to a new branch and change this PR to only fetch the sources inside `gpupad`'s `package.nix`? (Just take the `src` value from e.g. `spirv-reflect` and put it inside the `let in` block alongside `ktx-src`)

We can possibly do the separate package thing later, but I'd stick to the simple version for now.
