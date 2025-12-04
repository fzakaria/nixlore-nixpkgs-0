From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: 25.09.0 -> 25.09.1
Date: Thu, 04 Dec 2025 01:35:08 +0000
Message-ID: <466293.c3609570180@nixpkgs.nixlore.dev>
In-Reply-To: <466293@nixpkgs.nixlore.dev>
References: <466293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466293#issuecomment-3609570180
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue. The test that hangs is `0287`. I think it's this test:

```
AT_SETUP([IP packet buffering])
```

I haven't had more time to explore why it happens though, yet. Let me know if you are looking into it so that we don't duplicate efforts.
