From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Thu, 26 Nov 2026 12:07:53 +0000
Message-ID: <538524.c7191605108@nixpkgs.nixlore.dev>
In-Reply-To: <538524@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#issuecomment-7191605108
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed 4b6812272fef: fixed the commit-author email that failed the commits lint (author fields were mangled during an earlier history rewrite — `Gautier` / `DI` — now restored to `Gautier DI FOLCO <foss@difolco.dev>` on all commits), replaced the `{literal}` role in `services.nanobot.host`'s description with a plain code span (the option-docs renderers reject `{literal}` — this broke the nixos-manual build), and trimmed the release-notes bullet per the style guide. Reply to the docs bot: the release-notes entry is a bullet in the 26.11 release summary, not a manual section, so it now reads "- [nanobot](…), a personal AI agent bundling a WebUI, chat-channel integrations, tools, memory, MCP, model routing, and SQLite-backed session history. Available as services.nanobot." — imperative/explanatory guidance doesn't apply to this format, matching the neighboring entries.
