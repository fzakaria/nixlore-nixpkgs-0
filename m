From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] logseq-og: rename from logseq, 0.10.15 -> 1.0.0-unstable-2026-11-18
Date: Mon, 23 Nov 2026 16:01:57 +0000
Message-ID: <590003.c7106499189@nixpkgs.nixlore.dev>
In-Reply-To: <590003@nixpkgs.nixlore.dev>
References: <590003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590003#issuecomment-7106499189
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked, it creates a new directory so it does look related to the rename. This will confuse users, maybe worthy of a release notes entry?

Something like:
```
logseq has been renamed to logseq-og as of version 1.0.0, which continues to use Markdown files. Because of the rename, you will need to point it to your Markdown files again to re-create your graph.
```

Before:
```
/home/$USER/.logseq
```
After:
```
/home/$USER/.logseq-og
```
