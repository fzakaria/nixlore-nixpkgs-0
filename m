From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mawk: 1.3.4-20240819 -> 1.3.4-20260302
Date: Mon, 13 Jul 2026 16:14:19 +0000
Message-ID: <533402.c4960077454@nixpkgs.nixlore.dev>
In-Reply-To: <533402@nixpkgs.nixlore.dev>
References: <533402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533402#issuecomment-4960077454
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wondered if this update fixes the mawk crash seen in master and release-26.05, but it does not:
> 
> ```
> $ ./result/bin/mawk --help
> *** buffer overflow detected ***: terminated
> Aborted                    (core dumped) ./result/bin/mawk --help
> ```

I should probably have made an issue about this, but since I already wrote the above, I'm also adding here that mawk was broken by 6980bafab2c123b5cec01e61a5e57e313926c977 ("bintools-wrapper: enable strictflexarrays1 hardening flag by default").
