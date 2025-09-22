From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 22 Sep 2025 17:37:03 +0000
Message-ID: <440681.c3320403050@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3320403050
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-build --eval-system aarch64-darwin -A nixVersions.stable.tests
Finished at 19:35:16 after 0s
/nix/store/sy8vn765njh5rkn4z3pf3k3hndrzahsl-test-nix-fallback-paths-version-equals-nix-stable
/nix/store/9zh2wrpyq2cipry8wqqw74lraam76g0k-nixpkgs-lib-tests-nix-2.31.2
/nix/store/h94y4h0nwh60ylx5psypa43wlaghgjbk-check-pkg-config-nix
/nix/store/5iwsfrlbyfirmmfn7l1wir61lq4h00m5-nix-src-version
```
