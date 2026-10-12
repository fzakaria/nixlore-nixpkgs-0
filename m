From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/tenstorrent: init
Date: Mon, 12 Oct 2026 22:19:54 +0000
Message-ID: <569761.c6133671630@nixpkgs.nixlore.dev>
In-Reply-To: <569761@nixpkgs.nixlore.dev>
References: <569761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569761#issuecomment-6133671630
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved :

```
gh api orgs/NixOS/teams --paginate --jq '.[] | select(.slug == "tenstorrent") | {slug, parent: .parent.slug}'
{
  "parent": "nixpkgs-maintainers",
  "slug": "tenstorrent"
}
```
