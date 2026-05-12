From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why would someone disable `security.enableWrappers`?
Date: Tue, 12 May 2026 15:44:30 +0000
Message-ID: <518955.c4432273417@nixpkgs.nixlore.dev>
In-Reply-To: <518955@nixpkgs.nixlore.dev>
References: <518955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518955#issuecomment-4432273417
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your suggestions :) I took 2 suggestions:

> Emit a warning or error if security.enableWrappers = false; and any wrapper is enabled.

And:

> ... you could add an assertion conditioned on !users.allowLoginless.

And both are enough to fix the issue... See:

- https://github.com/NixOS/nixpkgs/pull/519464/changes?w=1

Note it is better to ignore white spaces in the diff.
