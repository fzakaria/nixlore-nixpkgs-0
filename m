From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Sat, 01 Aug 2026 15:58:57 +0000
Message-ID: <547426.c5152199209@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5152199209
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I lean toward `$out/share/$pname/skills` as well. 

`$out/skills` doesn't make things simpler, mainly because a package may ship a single `SKILL.md` or multiple skills (like `agent-browser`). If this behavior is not unified, users will still have to assemble or symlink packaged skills into a directory that the Agentic CLI can recognize anyway.
