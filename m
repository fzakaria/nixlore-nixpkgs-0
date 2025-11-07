From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] apple-sdk_15: 15.2 -> 15.5, apple-sdk_26: init
Date: Fri, 07 Nov 2025 19:15:40 +0000
Message-ID: <459537.c3504408280@nixpkgs.nixlore.dev>
In-Reply-To: <459537@nixpkgs.nixlore.dev>
References: <459537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459537#issuecomment-3504408280
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7982 darwin rebuilds with this one, so we should probably just go with #459540 as that's what's of interest at the moment.

(interestingly most of these appear to be caused by a transitive dependency on MoltenVK through vulkan-loader / SDL / ffmpeg)
