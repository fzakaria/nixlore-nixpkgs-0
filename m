From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron-{source,bin,chromedriver}: updates
Date: Wed, 12 Nov 2025 13:20:53 +0000
Message-ID: <459455.c3521911702@nixpkgs.nixlore.dev>
In-Reply-To: <459455@nixpkgs.nixlore.dev>
References: <459455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459455#issuecomment-3521911702
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/460922 has a fix for `electron-source.electron_39`. We need to use the latest version of `gclient2nix`, which includes 4dc9b83879ce51e180f37acb8e78ededdbf72798 otherwise we break the build.
