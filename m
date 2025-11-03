From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Mon, 03 Nov 2025 18:16:01 +0000
Message-ID: <456953.c3481879493@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3481879493
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova these lines should be deactivated/activated based on CGO_ENABLED:  https://github.com/NixOS/nixpkgs/blob/staging/pkgs/build-support/go/module.nix#L253-L255

WDYT?
