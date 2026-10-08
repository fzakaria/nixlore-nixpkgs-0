From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 10.5p1 -> 10.6p1
Date: Thu, 08 Oct 2026 19:44:51 +0000
Message-ID: <570987.c6067738093@nixpkgs.nixlore.dev>
In-Reply-To: <570987@nixpkgs.nixlore.dev>
References: <570987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570987#issuecomment-6067738093
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt ssh-mldsa44-ed25519 is actually a signature algorithm, not a kex. We don't have an option for allowed signature algs in the module
