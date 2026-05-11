From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: shrink bootstrap closure
Date: Mon, 11 May 2026 17:04:57 +0000
Message-ID: <513872.c4422973158@nixpkgs.nixlore.dev>
In-Reply-To: <513872@nixpkgs.nixlore.dev>
References: <513872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513872#issuecomment-4422973158
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi Thanks, I can reproduce it. Looks like this is an existing problem with bootstrap-coreutils-5.0's rm being 32-bit. I will produce a patch for upstream.
