From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Mon, 27 Apr 2026 11:43:24 +0000
Message-ID: <513848.c4326670776@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#issuecomment-4326670776
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that `/nix/store` is pretty much world-writable. Maybe I should just use their OCI images, but it's very tedious to get a sha256sum of some file in a container image (probably skill issue). If there's a easier way to do it, I'm all for not packaging plugins & patching this.
