From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Fri, 31 Jul 2026 00:07:52 +0000
Message-ID: <547426.c5137568879@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5137568879
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm completely unfamiliar with this stuff, but maybe `$some_path/skills/$pname`?

Also: what about a separate output for skills? Would that even make sense?

Another thing of note: `hunk` uses `/share` but provides a symlink from `/skills`. So I guess `nu_scripts` is the only one to not have `/skills` in the root.
