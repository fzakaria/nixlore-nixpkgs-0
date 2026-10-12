From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jansson: 2.15.0 -> 2.15.1
Date: Mon, 12 Oct 2026 23:32:17 +0000
Message-ID: <560093.r5497057289@nixpkgs.nixlore.dev>
In-Reply-To: <560093@nixpkgs.nixlore.dev>
References: <560093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560093#pullrequestreview-5497057289
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`
- Verified that `jansson.passthru.tests` builds on `x86_64-linux`
- Built into a decent chunk of reverse dependencies on `x86_64-linux`, didn't notice any problems

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
