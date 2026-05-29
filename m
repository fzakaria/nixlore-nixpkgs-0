From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: 1.5.857 -> 1.5.901
Date: Fri, 29 May 2026 15:39:50 +0000
Message-ID: <523052.c4577083676@nixpkgs.nixlore.dev>
In-Reply-To: <523052@nixpkgs.nixlore.dev>
References: <523052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523052#issuecomment-4577083676
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the CI fails because of this. Does anyone have background about the issue and knows what to do?

```
removing `.git'...
rm: cannot remove '/nix/store/9iij81rqfj07xkmcmlgk7rgrsb6fqavh-source/.git/modules/3rdparty': Directory not empty
error: Cannot build '/nix/store/1kpq2dczvppnf899cmjx1w74vwq968af-source.drv'.
```

Edit: Rebased on master hoping that the issue was just related to the CI or something else. It does build on my computer.
