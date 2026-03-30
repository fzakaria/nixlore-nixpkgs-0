From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 09:06:46 +0000
Message-ID: <497465.c4153432669@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4153432669
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the latest cleanup review:

- removed the redundant `versionCheckProgram*` overrides and kept the defaulted `versionCheckHook`
- dropped the unneeded trailing slashes in the `cp` destinations
- collapsed the local `currentVersion` declarations to one line
- updated metadata to use `https://t3.codes` and inherit `platforms` from `nodejs.meta`

Rebuilt with `nix build -L .#t3code`; the version check still passes. The branch remains a single amended commit.
