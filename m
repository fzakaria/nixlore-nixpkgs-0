From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixed Odamex & update to 11.0.0
Date: Sun, 20 Jul 2025 08:48:52 +0000
Message-ID: <426850.c3094364558@nixpkgs.nixlore.dev>
In-Reply-To: <426850@nixpkgs.nixlore.dev>
References: <426850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426850#issuecomment-3094364558
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, please, read the contribution docs (linked in the checklist) on how to 1) order (each commit should not depend on its child commits) and 2) name commits (same convention holds for the PR titles as well).

Your edits should be grouped in such order:
1. update + extra deps (since they are necessary for the updated version to build)
2. add yourself to `/maintainers`
3. adopt the package
