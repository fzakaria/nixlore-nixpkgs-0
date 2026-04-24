From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rspamd
Date: Fri, 24 Apr 2026 22:15:01 +0000
Message-ID: <513193.c4316722662@nixpkgs.nixlore.dev>
In-Reply-To: <513193@nixpkgs.nixlore.dev>
References: <513193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513193#issuecomment-4316722662
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I `git bisect`ed the offending commit:
```
9cadaf6932b7c926e468f777549d57f04a7212da is the first bad commit
```

~~Am I the only one who feels like I wasted time~~
