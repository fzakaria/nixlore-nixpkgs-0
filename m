From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: replace gnu parallel with xargs for paralellism
Date: Wed, 01 Jul 2026 17:32:27 +0000
Message-ID: <537418.c4858397338@nixpkgs.nixlore.dev>
In-Reply-To: <537418@nixpkgs.nixlore.dev>
References: <537418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537418#issuecomment-4858397338
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think so too.

But parallel could help, in the cases where suppose:

Available bandwidth is: 100MB/s
We have two models two download, one from huggingface
another from ollama server.

1. official ollama server is providing 40MB/s
2. remaining bandwidth (60MB/s) could be utilised if we download another model parallely from huggingface.

IMHO, keep this.
