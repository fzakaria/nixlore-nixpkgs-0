From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] grafana-loki,promtail: 3.6.2 -> 3.6.3
Date: Mon, 15 Dec 2025 23:44:41 +0000
Message-ID: <471106.r3580599472@nixpkgs.nixlore.dev>
In-Reply-To: <471106@nixpkgs.nixlore.dev>
References: <471106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471106#pullrequestreview-3580599472
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~shellSession
$ nix-build -A grafana-loki.tests --system x86_64-linux
/nix/store/mhimp9fn5dx5mb68vx7shzyi9dc3y2vx-vm-test-run-loki
/nix/store/022k7zqv8dim3d7xklj0flflbw7pbgc3-grafana-loki-3.6.3-test-version
~~~
