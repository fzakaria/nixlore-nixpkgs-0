From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Mon, 24 Aug 2026 16:54:53 +0000
Message-ID: <509289.c5398505831@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289#issuecomment-5398505831
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, thanks for your PR! Sadly, it looks like the maintainer has archived their repositories... https://github.com/hoshinolina. New additions to nixpkgs should be maintained upstream, per the [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package).

Here is the reason why hoshinolina no longer maintains it:
https://github.com/hoshinolina/spout2pw.lina.yt/commit/be7cd34edabd040887e0915b712a89a2b82f0891#diff-200abda264c3530e9cdb5d895e25d50bc3ed567079b39fe2ee3c1d1b5d661e09R47

> **NOTE: Spout2pw is no longer maintained, as I am [no longer working on the Linux ecosystem](https://vt.social/@lina/116753666008716708).**
The existing releases should continue to work with [this](https://github.com/hoshinolina/Proton/releases/tag/GE-Proton10-34-lina-fixes-v2) Proton build. A [third-party fork](https://github.com/tasokait/spout2pw/releases/) is available.

I will look at the fork by @tasokait and maybe adjust this PR to use that new version.
For now I will leave this as a draft PR.
