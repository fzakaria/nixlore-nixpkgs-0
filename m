From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fortify-headers: 1.1 -> 3.0.1
Date: Thu, 19 Feb 2026 22:17:18 +0000
Message-ID: <491567.c3930458123@nixpkgs.nixlore.dev>
In-Reply-To: <491567@nixpkgs.nixlore.dev>
References: <491567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491567#issuecomment-3930458123
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It will only trap non-conformant programs. This means that fortify level 2 is treated in the same way as level 1.

Wow that's weird - they still won't support level 2, so it means 1 and 3 are supported, and `tests.hardeningFlags` confirms this.
