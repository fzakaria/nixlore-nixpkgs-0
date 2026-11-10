From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Apparmor: Allow locking config dir
Date: Tue, 10 Nov 2026 20:25:35 +0000
Message-ID: <582256.r5848687679@nixpkgs.nixlore.dev>
In-Reply-To: <582256@nixpkgs.nixlore.dev>
References: <582256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582256#pullrequestreview-5848687679
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for noticing that, I found an opportunity for improvement.

Since this change is required for allowing `nixosTests.transmission_4` to pass it should be relevant to the current ZHF (#584347).
I believe the failed test is caused by #578134, which has been backported to 26.05.
