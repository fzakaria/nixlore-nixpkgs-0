From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl-impersonate: adopt, switch to maintained fork and update 1.5.6 -> 2.1.0
Date: Thu, 20 Aug 2026 19:22:27 +0000
Message-ID: <554045.c5360628004@nixpkgs.nixlore.dev>
In-Reply-To: <554045@nixpkgs.nixlore.dev>
References: <554045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554045#issuecomment-5360628004
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this broke cross compilation, e.g. `nix-build -A pkgsCross.aarch64-multiplatform.curl-impersonate`
