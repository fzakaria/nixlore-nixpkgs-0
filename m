From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-ollama: 0.15.1 -> 0.16.0
Date: Tue, 21 Apr 2026 20:05:06 +0000
Message-ID: <511810.r4150475997@nixpkgs.nixlore.dev>
In-Reply-To: <511810@nixpkgs.nixlore.dev>
References: <511810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511810#pullrequestreview-4150475997
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Upstream diff looks unproblematic
- Verified that all of `python3{13,14}Packages.llm-ollama{.tests}` build on `x86_64-linux`, as well as `llm.withPlugins { llm-ollama = true; }`

Reviewed-by: thunze <thunze@users.noreply.github.com>
