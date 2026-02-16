From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Mon, 16 Feb 2026 22:31:57 +0000
Message-ID: <475836.c3910780931@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3910780931
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh noes, there's already a merge conflict.

Rebased, it was only the changelog! In the meantime it seems that the radicle package has been updated to the new one with support for systemd creds, so I've updated to use the published/expected cred names, and the bindmount is no longer needed.

The PR is now much simplified and mostly tries to just use ImportCredential. @arianvp I hope this is closer to what you're looking for.
