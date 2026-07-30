From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Thu, 30 Jul 2026 09:47:36 +0000
Message-ID: <547121.c5129249488@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121#issuecomment-5129249488
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that Gnuradio won't detect uhd 4.10:

```
gnuradio> -- ######################################################
gnuradio> -- # Gnuradio disabled components
gnuradio> -- ######################################################
gnuradio> --   * python-support
gnuradio> --   * doxygen
gnuradio> --   * gr-ctrlport
gnuradio> --   * gr-qtgui
gnuradio> --   * gr-uhd
gnuradio> --   * gr-uhd UHD 4.0 RFNoC
```

I'm working on this now...

> drafting for now; i'll investigate regressions later but probably not today. sorry, i should've tested dependencies myself first.

No worries, it seems to me that the people involved in this issue care for uhd just as much as you are, and it is perfectly OK to open a PR with this scale of dependent packages, without fully checking they all build.
