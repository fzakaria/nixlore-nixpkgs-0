From: "laurentS" <laurentS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.transformers-rb: init at 0.1.7
Date: Tue, 14 Apr 2026 11:16:51 +0000
Message-ID: <505779.c4243449019@nixpkgs.nixlore.dev>
In-Reply-To: <505779@nixpkgs.nixlore.dev>
References: <505779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505779#issuecomment-4243449019
X-GitHub-Login: laurentS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how were you intending to consume `tokenizers` ? most projects should be using `bundix`, `rubyPackages` are means to simpler/temp setups

Your comments (and yet-another-reading-of-the-docs-and-source) eventually cleared up a misunderstanding I had: `bundix` will *not* make use of the packaged gems in nixpkgs. It somehow it escaped me. (I do use `bundix` in my project)

With this in mind, I see much better why you were challenging the use of this PR. I have a few questions which are probably better suited for discourse. I'll post them there.

Shall I close this PR in the meantime? Sorry for the noise, but also thank you for helping me figure things out :)
