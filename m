From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: fix ripgrep path
Date: Mon, 12 Jan 2026 08:35:27 +0000
Message-ID: <478302.c3737403028@nixpkgs.nixlore.dev>
In-Reply-To: <478302@nixpkgs.nixlore.dev>
References: <478302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478302#issuecomment-3737403028
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest adopting patches from the upstream PR (google-gemini/gemini-cli#11847) rather than using `substituteInPlace` here.
It’s also worth linking the upstream issue (google-gemini/gemini-cli#11438) for context.

---
Oops, it seems like the upstream PR is stale and has unresolved conflicts. Let's stick with `substituteInPlace` for now, but we should still follow up on the related issue.
