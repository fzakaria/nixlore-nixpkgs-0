From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Fri, 06 Mar 2026 17:31:15 +0000
Message-ID: <495303.c4013049550@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4013049550
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could make this system a provider for this contract quite trivially.

if that works it should address the `LoadCredential` question, yeah.

on another note, i no longer see the round-trip mechanism in this version. that makes me wonder if my [earlier classification](https://github.com/NixOS/nixpkgs/pull/432529/#issuecomment-3686663833) of whether cases needed such a round-trip is still relevant.

if not, perhaps one of those other use-cases for contracts might raise less questions?
