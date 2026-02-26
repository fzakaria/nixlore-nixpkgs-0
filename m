From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.2.5 -> 0.2.9
Date: Thu, 26 Feb 2026 09:19:42 +0000
Message-ID: <494155.c3965254955@nixpkgs.nixlore.dev>
In-Reply-To: <494155@nixpkgs.nixlore.dev>
References: <494155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494155#issuecomment-3965254955
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we have 19 related commits, it might be better to cherry-pick all the commits into one PR and manually backport. Otherwise, we need to create 19 PRs.

```txt
3ad96b16b8a3270b5a777bb1341ef13188dafc21 fresh-editor: 0.2.5 -> 0.2.9 (#494155)
91f8e67f18cd59cd3038b2d95bc70bdef30bc663 fresh-editor: 0.2.3 -> 0.2.5 (#492921)
603db4b085b86169955d3a75287165a2136256cb fresh-editor: 0.2.1 -> 0.2.3 (#490351)
f08307640edb2f5afda9db103d79d28542412128 fresh-editor: 0.2.1 -> 0.2.3 (#490219)
d2e55892626954a846bcc078f1f463c9429c3828 fresh-editor: 0.1.99 -> 0.2.1 (#489161)
10037847519dfeb1fce330ff04b16f0008ad50ff fresh-editor: Remove binaryNativeCode source provenance (#488636)
c0f00d16c4309cc76169393bb334e6b48732be01 fresh-editor: 0.1.97 -> 0.1.99 (#487910)
54b154f971b71d260378b284789df6b272b49634 fresh-editor: enable `--no-upgrade-check` by default (#485462)
40f9216b6200025ab73af28366b5e0fb9e1d66bd fresh-editor: 0.1.90 -> 0.1.97 (#484812)
a44b34398406f57b6785206f2087041dbbea9f64 fresh-editor: 0.1.88 -> 0.1.90 (#484148)
a5378e67b60792f8a60a3fc268f2a39945cb6f98 fresh-editor: 0.1.87 -> 0.1.88 (#483133)
cafaa2cdf40e584962cb61eab2c162aa29d38cbb fresh-editor: remove `env.RUSTY_V8_ARCHIVE` (#482804)
33daf5028a489989ce7df9ce21009259a5143610 fresh-editor: 0.1.86 -> 0.1.87 (#482809)
8ed6d11a5b27f15f30ca24667a7f3090d47803fc fresh-editor: 0.1.77 -> 0.1.86 (#482054)
53e73ced9f45fa21d7013c4adf084bea0e894a45 fresh-editor: 0.1.75 -> 0.1.77 (#481138)
dbfd996384f02d005f4e20219ddc2e6b0a19db1f fresh-editor: 0.1.70 -> 0.1.75 (#478965)
7390b32de55d145cf03b5eece29113704d1b713b fresh-editor: add randoneering as maintainer (#478441)
4f3531b7e8db285d7d0fd154b0954eae47fde181 fresh-editor: 0.1.67 -> 0.1.70 (#477012)
76b127a8afe33694ea32785060282411e19ea8b9 fresh-editor: init at 0.1.67 (#475139)
```
