From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LangChain: HTMLHeaderTextSplitter.split_text_from_url SSRF Redirect Bypass
Date: Wed, 09 Sep 2026 00:08:40 +0000
Message-ID: <513915.c5593691931@nixpkgs.nixlore.dev>
In-Reply-To: <513915@nixpkgs.nixlore.dev>
References: <513915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513915#issuecomment-5593691931
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `python3Packages.langchain-text-splitters` 1.1.2, which is in both master (1c069fad1ab1) and release-26.05 (1c069fad1ab1) and the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
