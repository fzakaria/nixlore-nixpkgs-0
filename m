From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] color-lsp: init at 0.2.2
Date: Mon, 09 Feb 2026 17:38:46 +0000
Message-ID: <481689.r3774488116@nixpkgs.nixlore.dev>
In-Reply-To: <481689@nixpkgs.nixlore.dev>
References: <481689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481689#pullrequestreview-3774488116
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good in general, but you need to restructure the commits:

1. Commit adding yourself to the maintainer-list in one commit, with `maintainers: add <your username>`
2. Commit the new package in another commit with `color-lsp: init at 0.2.2`

Besides that it looks good.
