From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Sun, 25 Oct 2026 15:49:54 +0000
Message-ID: <512577.c6399752808@nixpkgs.nixlore.dev>
In-Reply-To: <512577@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#issuecomment-6399752808
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this PR introduces a breaking change

Wait, no it doesn't.

This change is backwards compatible thanks to the option renames. Existing nspawn configs would continue to function but would just raise a warning.
