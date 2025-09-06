From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] forgejo: 12.0.2 -> 12.0.3, forgejo-lts: 11.0.4 -> 11.0.5
Date: Sat, 06 Sep 2025 17:41:59 +0000
Message-ID: <440656.r3193438907@nixpkgs.nixlore.dev>
In-Reply-To: <440656@nixpkgs.nixlore.dev>
References: <440656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440656#pullrequestreview-3193438907
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A forgejo -A forgejo.tests -A forgejo-lts -A forgejo-lts.tests --system x86_64-linux
/nix/store/r0a68504vzmn293dzm10dw4shx0yqg2x-forgejo-12.0.3
/nix/store/ybkxyamy4iz20zwmy04036yygh7f29gd-vm-test-run-forgejo-mysql
/nix/store/8lxsf607xdar9fxx0afkynw4rfrv9dqv-vm-test-run-forgejo-postgres
/nix/store/jwy58kh1nrmxcrn836iqj6mi3cqs2n9c-vm-test-run-forgejo-sqlite3
/nix/store/q3gh6zzyc9ankk1y3p0c2cqxxxb3lvp0-forgejo-lts-11.0.5
/nix/store/js46gn4pl47y9hb4czwcqf5yb1b2ml9y-vm-test-run-forgejo-mysql
/nix/store/gaiv6s3rrxknn0ps1ygyqaycakqr2w37-vm-test-run-forgejo-postgres
/nix/store/pvy0ihwzx94qp1zckap3sd2zpncix83n-vm-test-run-forgejo-sqlite3

# nix-build -A forgejo -A forgejo.tests -A forgejo-lts -A forgejo-lts.tests --system aarch64-linux
/nix/store/sd9nisv4pk0r7la52rc1g3nzgjrlj32x-forgejo-12.0.3
/nix/store/32aqmivkds8155b0zl4d24rbwl2m6jmj-vm-test-run-forgejo-mysql
/nix/store/c93ilc7p3hpnschbr758izbp88b765i0-vm-test-run-forgejo-postgres
/nix/store/hag4dsj250k607ybl3ivsf5s4r29pwyd-vm-test-run-forgejo-sqlite3
/nix/store/my0r84292yq5dfb05411l7clqhi1ffvc-forgejo-lts-11.0.5
/nix/store/rf42b6vcxlwrywzj3cfaj767ya5bnd7z-vm-test-run-forgejo-mysql
/nix/store/xqkimhyfmqs3kip6mzb160yd9449pk36-vm-test-run-forgejo-postgres
/nix/store/rpw8ikyzdn6y3kpw0i1zfx235s1yzrwd-vm-test-run-forgejo-sqlite3
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
