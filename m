From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Fri, 09 Oct 2026 22:48:04 +0000
Message-ID: <572133.c6090571103@nixpkgs.nixlore.dev>
In-Reply-To: <572133@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#issuecomment-6090571103
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous nixpkgs PR makes more sense probably IMO - it uses the binary releases (gpg signed by me) and doesn't need cross builds or anything like that. Plus our build is really rather slow. A single architecture build of the SDK would be somewhat useless.

This is all we do to actually use nix to depend on Microkit: https://github.com/au-ts/sddf/blob/7e6530f2f9a6fc43f62f6b91cfa1708a712dd86b/flake.nix#L118

(I'm not entirely sure why both this and the previous PR don't claim support for all 4 architectures we do)
