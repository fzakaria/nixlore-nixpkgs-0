From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: build fails with enableExperimental = true; missing librice dependency
Date: Sun, 29 Mar 2026 10:33:02 +0000
Message-ID: <504443.c4149873634@nixpkgs.nixlore.dev>
In-Reply-To: <504443@nixpkgs.nixlore.dev>
References: <504443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504443#issuecomment-4149873634
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem to build with librice 0.4.0 even we added it:

```
/build/webkitgtk-2.52.1/Source/WebCore/platform/rice/GRefPtrRice.h:34:47: error: use of undeclared identifier 'rice_turn_config_ref'; did you mean 'rice_turn_config_free'?
   34 | WTF_DEFINE_GREF_TRAITS_INLINE(RiceTurnConfig, rice_turn_config_ref, rice_turn_config_unref)
      |                                               ^~~~~~~~~~~~~~~~~~~~
      |                                               rice_turn_config_free
```
