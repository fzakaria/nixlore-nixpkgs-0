From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] Enable Virtualbox guest additions for AARCH64
Date: Sun, 05 Oct 2025 04:00:43 +0000
Message-ID: <434952.r3302160939@nixpkgs.nixlore.dev>
In-Reply-To: <434952@nixpkgs.nixlore.dev>
References: <434952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434952#pullrequestreview-3302160939
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disregard my earlier approval.

Shouldn't the two jobs that succeeded on x86_64-linux not fail, if we're enabling this?
```
linuxPackages_5_10_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions)
linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
```

(The four jobs failing on x86_64-linux already fail on Hydra.)
