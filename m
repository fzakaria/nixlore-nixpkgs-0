From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringssl: don't install test-only artifacts
Date: Tue, 30 Sep 2025 09:04:28 +0000
Message-ID: <447300.c3350828850@nixpkgs.nixlore.dev>
In-Reply-To: <447300@nixpkgs.nixlore.dev>
References: <447300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447300#issuecomment-3350828850
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Issue validated : (if `doCheck = false;`)
```
Running phase: installPhase
install: cannot stat 'libboringssl_gtest.a': No such file or directory
install: cannot stat 'libtest_support_lib.a': No such file or directory
```

Best Regards
