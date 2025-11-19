From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Wed, 19 Nov 2025 22:05:47 +0000
Message-ID: <461605.c3554812549@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3554812549
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #461021 will take care of you for now, but note that `open-webui` [breaks down all the time](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20state%3Aopen%20open-webui%20in%3Atitle) due to its exceptionally wide dependency tree.
