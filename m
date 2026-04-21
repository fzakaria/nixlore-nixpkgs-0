From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Tue, 21 Apr 2026 14:50:51 +0000
Message-ID: <506897.c4289495253@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4289495253
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will point out that doing the kinds of interactive UIs that would require a TTY in activation scripts goes against the documentation's suggestion that activation should be fast and idempotent, as well as the fact that systemd stage 1 is now the default and runs activation in a systemd unit where stdio is just connected to the journal.

I am not sure where my activation script gave idea to you that it is not fast or idempotent, or that it is interactive. It is fast and idempotent, also it is not interactive at all, it just relies being connected to the TTY to get the current shell capabilities (but this is not against any of the 3 things you said).
