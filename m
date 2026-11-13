From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: t3code: app-name mismatch breaks access to existing encrypted data
Date: Fri, 13 Nov 2026 09:07:09 +0000
Message-ID: <575671.c6848734703@nixpkgs.nixlore.dev>
In-Reply-To: <575671@nixpkgs.nixlore.dev>
References: <575671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575671#issuecomment-6848734703
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that the decryption failure leads to `t3code-desktop` not reading any of the existing settings (while the web version launched with `t3` still works).

A partial migration is to simply delete (or rename) `$HOME/.t3/userdata/connection-catalog.json`. This will allow all the remaining settings/data to still be read. Remote connections have to be set up manually again, but the data (e.g., existing threads) on the remotes show up again once the connection have been set up again.

I hope this is helpful to anyone in the same situation.

*Researched with Codex (GPT-6.1-Sol)*
