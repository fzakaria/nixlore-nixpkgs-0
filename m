From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Tue, 30 Dec 2025 07:36:06 +0000
Message-ID: <474601.c3698539819@nixpkgs.nixlore.dev>
In-Reply-To: <474601@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#issuecomment-3698539819
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, why would it say

> 1 package built: nixpkgs-manual

??

EDIT:

Granted I don't use `nixpkgs-review` that often, but the command I ran:

```console
$ nixpkgs-review pr 474601 --post-result
```

Odd. Regardless it doesn't seem that this PR has changed how MPV builds for aarch64-darwin -- thanks for looping me in!
