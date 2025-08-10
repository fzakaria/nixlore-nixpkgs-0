From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ghostunnel: Documentation rendering bug
Date: Sun, 10 Aug 2025 16:11:58 +0000
Message-ID: <432550.c3172742051@nixpkgs.nixlore.dev>
In-Reply-To: <432550@nixpkgs.nixlore.dev>
References: <432550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432550#issuecomment-3172742051
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll agree that it looks weird, but this is intentional. Do I understand correctly that this only affects how the manual looks, but does not cause any other issues? Otherwise we can revert immediately.
The `<imports ...>` syntax is meant to convey that the option is available only when imported.

We could change the `< >` to `[ ]`, borrowing from XQuery conditions, but I don't think that changes the overall picture that much.
