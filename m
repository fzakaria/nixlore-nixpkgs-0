From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Fri, 14 Nov 2025 19:15:35 +0000
Message-ID: <461605.c3534208231@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3534208231
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> langchain-community build failure

Might require updating `langchain-community` to `0.4` and [packaging `langchain-classic`](https://github.com/langchain-ai/langchain-community/blob/c3a9294d4b9e0e0cb6716e5f4b6198bd4853a08b/libs/community/pyproject.toml#L16)
