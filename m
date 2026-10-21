From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neuro-karaoke-wrapper: init at 1.8.1
Date: Wed, 21 Oct 2026 20:18:59 +0000
Message-ID: <564974.c6325648438@nixpkgs.nixlore.dev>
In-Reply-To: <564974@nixpkgs.nixlore.dev>
References: <564974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564974#issuecomment-6325648438
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am relatively new to this so everything I say might not be 100 percent, but I will try my best.

Firstly you will want to squash everything into two commit.

1. Squash commits

(I can help with this if needed)

Commit 9a682b2 and commit c11381c should be squashed into one commit with the commit message "maintainers: add semka612" as commit 9a682b2 is already titled. 

You will also want to squash the other 4 commits into one commit with the title of "neuro-karaoke-wrapper: init at 1.8.1" as 783c5ec is currently titled.

This should result in there only being two commit in the pull request, one with the edits to the maintainers file and a second with the actual package contents.

2. Derivation file whitespace

I don't know a whole lot about the package derivation file to comment on it. The only suggestion I would make would be to add a little whitespace such as a newline on lines 5, 27.
