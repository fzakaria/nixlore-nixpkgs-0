From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-packages: add nodejs.npm to buildInputs
Date: Mon, 09 Mar 2026 18:14:52 +0000
Message-ID: <498077.c4025804168@nixpkgs.nixlore.dev>
In-Reply-To: <498077@nixpkgs.nixlore.dev>
References: <498077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498077#issuecomment-4025804168
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`node2nix` is being dropped as well (see the same PR), due to being unmaintained and being unused in-tree (besides `nodePackages`, which, as stated, is being dropped). If you rely on it for something, you should switch those things to builders such as `buildNpmPackage` or similar.
