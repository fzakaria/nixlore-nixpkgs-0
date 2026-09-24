From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] chromium,chromedriver: 153.0.8010.52 -> 154.0.8037.57
Date: Thu, 24 Sep 2026 20:51:42 +0000
Message-ID: <566567.c5822049190@nixpkgs.nixlore.dev>
In-Reply-To: <566567@nixpkgs.nixlore.dev>
References: <566567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566567#issuecomment-5822049190
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~shellSession
$ nix-build -A chromedriver -A chromium -A nixosTests.chromium --system aarch64-linux
/nix/store/0dp82x6lccwrg8qsdbcrzap4hd71i5xv-chromedriver-unwrapped-154.0.8037.57
/nix/store/9n22g23s8ba53zyg7slv8jzj30qxmwfj-chromium-154.0.8037.57
/nix/store/kq2glz3q84mdy3k7rxvv7hr4hd1c7jym-vm-test-run-chromium-stable
~~~
