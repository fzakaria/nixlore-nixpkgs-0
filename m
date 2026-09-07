From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 07 Sep 2026 08:28:24 +0000
Message-ID: <534339.r5129562326@nixpkgs.nixlore.dev>
In-Reply-To: <534339@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#pullrequestreview-5129562326
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I see the issue now. There are no maintainers for patchelf/patchelfHook. For autoPatchelfHook it would be a no-brainer. but for patchelfHook, the blast radius is immense.

While theoretically this change should have no impact, I am pretty sure there will be packages out there that will break on the change.

So, I am okay to approve it, it makes sense. But I would like more approvals, a discussion on discourse, or just let someone else take the responsibility to merge it.

Reviewed-by: layus <layus@users.noreply.github.com>
