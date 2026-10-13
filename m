From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linux: generate deterministic module signatures and certificates
Date: Tue, 13 Oct 2026 02:12:16 +0000
Message-ID: <571181.c6136698959@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181#issuecomment-6136698959
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if we could catch this error at module build time but unfortunately the kernel explicitly silences the error:

https://github.com/torvalds/linux/blob/v7.2/scripts/Makefile.modinst#L108-L109

So I’m not sure there’s anything great that can be done to catch it earlier, without a hook or similar.
