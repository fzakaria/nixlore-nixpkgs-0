From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/acme: default keyType policy
Date: Fri, 04 Dec 2026 22:32:04 +0000
Message-ID: <597512.c7426048692@nixpkgs.nixlore.dev>
In-Reply-To: <597512@nixpkgs.nixlore.dev>
References: <597512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597512#issuecomment-7426048692
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, i appears that "nixos/tests/acme/http01-builtin.nix" tests against lego's default of "ec384" instead of the modules default of "ec256".

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/acme/http01-builtin.nix#L97
