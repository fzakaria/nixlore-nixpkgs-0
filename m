From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS ue-authentications Endpoint ogs-timer.c ogs_sbi_xact_add denial of service
Date: Wed, 09 Sep 2026 22:28:18 +0000
Message-ID: <526333.c5609603649@nixpkgs.nixlore.dev>
In-Reply-To: <526333@nixpkgs.nixlore.dev>
References: <526333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526333#issuecomment-5609603649
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4473 was fixed by 68ab28cd8, which stops the timer-pool exhaustion behind the crash, and is in v2.8.0. both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this
