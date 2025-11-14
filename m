From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move cmake into nativeBuildInputs
Date: Fri, 14 Nov 2025 22:35:39 +0000
Message-ID: <461718.c3534930852@nixpkgs.nixlore.dev>
In-Reply-To: <461718@nixpkgs.nixlore.dev>
References: <461718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461718#issuecomment-3534930852
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dune3d` uses cmake to discover some libraries but the build process uses `meson`
