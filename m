From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modular-services: only emit ExecReload when there is a reload command
Date: Sat, 01 Aug 2026 20:40:09 +0000
Message-ID: <548052.r4835694197@nixpkgs.nixlore.dev>
In-Reply-To: <548052@nixpkgs.nixlore.dev>
References: <548052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548052#pullrequestreview-4835694197
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Commit message 1
> modular-services: fix comment on mainExecReload

This edited a description, not a comment.

> not for `mainExecReload`

Does systemd not support multiple reload commands? What's the cause here?
