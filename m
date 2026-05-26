From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Tue, 26 May 2026 01:44:32 +0000
Message-ID: <523841.c4538947140@nixpkgs.nixlore.dev>
In-Reply-To: <523841@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#issuecomment-4538947140
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few packages already do this, they put the `.electron-dist` directory inside `$HOME`, but this requires the `writableTmpDirAsHomeHook`, which is overkill IMO.

I would disagree. `writableTmpDirAsHomeHook` pretty much only does this, and it's more idiomatic and correct to use it. There's really no reason not to, from my perspective.
