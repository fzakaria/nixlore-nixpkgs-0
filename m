From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 12:54:21 +0000
Message-ID: <461021.r3492521236@nixpkgs.nixlore.dev>
In-Reply-To: <461021@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#pullrequestreview-3492521236
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more things I noticed:

- `langchain-classic`: commit message should have the correct version number
- `langchain-core`: Tests are currently failing, would need `langchain-model-profiles`, but I'm fine with ignoring that for now (they are probably in `passthru.tests` for a reason)
- `langchain-core`: `nativeCheckInputs` doesn't need httpx anymore
- `langchain-mistralai`: `meta.changelog` needs fixing
