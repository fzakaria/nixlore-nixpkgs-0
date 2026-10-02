From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Fri, 02 Oct 2026 15:25:36 +0000
Message-ID: <569264.c5955599617@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5955599617
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm picking commit c0e4b6c229bd075e27e1ecae610c1b5cc236459d fixes `python312Packages.anyio`.

The [starlette](https://github.com/NixOS/nixpkgs/pull/569174/changes/0de3d246ca7d864434f3b0c74560740f1e8240a8) commit from that PR is also necessary for `ceph.tests`.
