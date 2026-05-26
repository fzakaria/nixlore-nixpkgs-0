From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why would someone disable `security.enableWrappers`?
Date: Tue, 26 May 2026 14:19:35 +0000
Message-ID: <518955.c4544960550@nixpkgs.nixlore.dev>
In-Reply-To: <518955@nixpkgs.nixlore.dev>
References: <518955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518955#issuecomment-4544960550
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't seem outlandish to not want any setuid binary on the filesystem, especially for an embedded system.

Exactly, this was introduced for embedded non-interactive systems.

> whether we should somehow ban or at least warn users from setting security.enableWrappers = false, because otherwise they will encounter nasty trouble.

Why would you enable this option in the first place if you don't understand it? It's not a default, not at all exposed to "normal" users. So IMO it can just remain as it is.
