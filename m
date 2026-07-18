From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: support sqlite3 3.4.0
Date: Sat, 18 Jul 2026 13:51:58 +0000
Message-ID: <542585.c5011505326@nixpkgs.nixlore.dev>
In-Reply-To: <542585@nixpkgs.nixlore.dev>
References: <542585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542585#issuecomment-5011505326
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out. You're right: no in-tree package currently uses these versions. The affected consumer in #542550 is an external `buildFlutterApplication`.

I have prepared a version-specific `customSourceBuilders` workaround for the reporter and will defer the shared builder change until an in-tree package update needs it.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

**Update:** I found a focused in-tree regression test that exercises the affected source-builder path.
