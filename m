From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 20:25:38 +0000
Message-ID: <482591.c3786541752@nixpkgs.nixlore.dev>
In-Reply-To: <482591@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#issuecomment-3786541752
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/numtide/llm-agents.nix/commit/b98d71e1304493df49b60ba9f52e093a7c9ac677 maybe can be used as a source to figure out what to do here? I didn't try it, it uses a custom wrapper rather than autoPatchelfHook (https://github.com/numtide/llm-agents.nix/pull/1111#issuecomment-3582620957 https://github.com/mic92/wrap-buddy).
