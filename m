From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf-git-sh: support custom runtime providers for bat and fzf
Date: Tue, 02 Jun 2026 11:30:23 +0000
Message-ID: <521555.c4601948099@nixpkgs.nixlore.dev>
In-Reply-To: <521555@nixpkgs.nixlore.dev>
References: <521555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521555#issuecomment-4601948099
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be nice in theory, but I don't think it works here, because this is a plugin that we source, not a script that we run. At least, I couldn't get it to work that way when I first made the derivation. But if it did work it would be better than the current approach, so I'd be happy to be proved wrong, and would approve a PR if someone got it working that way.
