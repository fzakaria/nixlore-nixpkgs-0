From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Sat, 25 Apr 2026 14:01:30 +0000
Message-ID: <495872.c4319771648@nixpkgs.nixlore.dev>
In-Reply-To: <495872@nixpkgs.nixlore.dev>
References: <495872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495872#issuecomment-4319771648
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With intel-llvm now merged, I rebased this onto the latest master, built it using `intel-llvm.stdenv` (and removed acpp), and the build works as expected 👍

Thanks for the notice!
I rebased it on the latest master too and tried to build it locally and it succeeded! I am currently running a `nixpkgs-review`, so there is some proof of it building!

It takes quite a long time to compile, so I haven't tried turning on checks... Maybe it is worth looking into it before merging?
