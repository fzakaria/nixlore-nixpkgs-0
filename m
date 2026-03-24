From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: add glib-networking
Date: Tue, 24 Mar 2026 09:25:36 +0000
Message-ID: <502940.c4116655101@nixpkgs.nixlore.dev>
In-Reply-To: <502940@nixpkgs.nixlore.dev>
References: <502940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502940#issuecomment-4116655101
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You changed the PR title which is fine, but the commit still doesn't fit the convention. Since we're dealing with a single commit, [amending it](https://stackoverflow.com/questions/179123/how-to-modify-existing-unpushed-commit-messages#179147) would be enough in this case:

```shellSession
git commit --amend -m "readest: fix Login by adding glib-networking"
```
