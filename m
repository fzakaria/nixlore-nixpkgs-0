From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: 8.0.2042 -> 9.0.16 (and drop pcre)
Date: Wed, 23 Sep 2026 14:25:52 +0000
Message-ID: <547363.c5796635128@nixpkgs.nixlore.dev>
In-Reply-To: <547363@nixpkgs.nixlore.dev>
References: <547363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547363#issuecomment-5796635128
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShadowRZ There is no release yet but one is planned in the meantime i update to the latest master and tested the pcre support which looks good to me 

```
> object regex = Regexp.PCRE("\\d+");
> regex->match("Pike 9.0");
(1) Result: 1
> object regex = Regexp.PCRE2("\\d+");
> regex->match("Pike 9.0");
(2) Result: 1
```
