From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: keyutils (fixes #505869)
Date: Thu, 02 Apr 2026 20:53:17 +0000
Message-ID: <505874.c4180418420@nixpkgs.nixlore.dev>
In-Reply-To: <505874@nixpkgs.nixlore.dev>
References: <505874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505874#issuecomment-4180418420
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but the request-key helper does not come from PATH, See `pkgs/os-specific/linux/kernel/request-key-helper.patch`

Nevermind. I misunderstood what you mean.
Anyway, this is an indirect call and I have no idea of the idiomatic way of handling this (or do we handle this at all?).
