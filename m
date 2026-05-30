From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat13: fix patch evaluation
Date: Sat, 30 May 2026 17:57:04 +0000
Message-ID: <525243.c4583619132@nixpkgs.nixlore.dev>
In-Reply-To: <525243@nixpkgs.nixlore.dev>
References: <525243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525243#issuecomment-4583619132
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode is this good to merge? Is there anything else you want? This does fix the build on `x86_64-linux`, and keeps the build on `aarch64-darwin` passing. `x86_64-darwin` is failing in an unrelated way, and will hopefully be fixed by #519065. Haven't tested on `aarch64-linux`, but based on the `x86_64-linux` fixes I would imagine it would also be broken before, and then fixed after this patch.

aarch64-linux doesn't currently have a GNAT 13 bootstrap binary, so this change doesn't really affect that platform. We should probably mark it as broken, but I don't think it's a concern for this PR.
