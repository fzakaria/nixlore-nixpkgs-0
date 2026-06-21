From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 21 Jun 2026 22:01:16 +0000
Message-ID: <533961.c4763418601@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#issuecomment-4763418601
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geri1701 please have a look at https://github.com/NixOS/nixpkgs/pull/513691
My first impression (after having very quick look only) is that this PR reverts these changes.
My understanding there was that we are waiting for KF6 update in qelectrotech because we don't want KF5 in NixOS. Alternatively, qelectrotech also has a non-Kde Framework build option, which was unfortunely broken when i checked.
