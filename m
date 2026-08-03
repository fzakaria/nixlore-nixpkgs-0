From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre2: remove withJitSealloc
Date: Mon, 03 Aug 2026 22:52:30 +0000
Message-ID: <548957.c5172586677@nixpkgs.nixlore.dev>
In-Reply-To: <548957@nixpkgs.nixlore.dev>
References: <548957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548957#issuecomment-5172586677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So my approach was to remove MemoryDenyWriteExecute where appropriate and await feedback from the respective maintainers if any.

Please instead `MemoryDenyWriteExecute = false; # pcre2 jit` to make the knowledge explicit.
