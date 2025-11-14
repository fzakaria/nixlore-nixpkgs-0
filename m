From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move cmake into nativeBuildInputs
Date: Fri, 14 Nov 2025 22:13:21 +0000
Message-ID: <461718.c3534856830@nixpkgs.nixlore.dev>
In-Reply-To: <461718@nixpkgs.nixlore.dev>
References: <461718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461718#issuecomment-3534856830
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kiranshila it's to help with cross-compilation. `cmake`, `pkg-config`, etc. are build-time dependencies so they should go in `nativeBuildInputs`
