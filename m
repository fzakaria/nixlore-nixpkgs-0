From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Mon, 27 Apr 2026 13:28:03 +0000
Message-ID: <485812.c4327348295@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4327348295
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think both this PR and the remaining IDE updates to 2026.1.x are fine to merge and even backport after branch-off. 
The changes in this PR are no breaking changes to anything, except potentially the JetBrains IDEs, which aren't fully functional right now without this PR. 

But I'm also fine with leaving this until branch-off. Would still prefer if we backport it to 26.05 then.
