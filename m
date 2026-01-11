From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: fix dynamic loading of vulkan
Date: Sun, 11 Jan 2026 15:46:31 +0000
Message-ID: <479024.r3647938801@nixpkgs.nixlore.dev>
In-Reply-To: <479024@nixpkgs.nixlore.dev>
References: <479024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479024#pullrequestreview-3647938801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Does SDL3 support Vulkan on macOS? If not, I suppose the dependency here is dead code on Darwin.

(non‐blocking, as the dependency is already unconditionally in the build inputs; just a passing thought, as it may increase reverse dependency closures)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
