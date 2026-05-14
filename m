From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport 25.11] macaulay2: init at 1.26.05
Date: Thu, 14 May 2026 14:00:21 +0000
Message-ID: <519886.c4451347910@nixpkgs.nixlore.dev>
In-Reply-To: <519886@nixpkgs.nixlore.dev>
References: <519886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519886#issuecomment-4451347910
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test that is failing on `aarch64-linux` is a known issue: [Macaulay2/M2#1745](https://github.com/Macaulay2/M2/issues/1745)

@alejo7797 Is this worth a patch to remove this test on aarch64 systems?  I have one, but if it's not necessary, I don't want to make things more complicated than they are already.  If it is, I'll add it to `master` and then cherry pick it here.

Edit: Actually, I think it is.
