From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS AUSF nausf-handler.c ogs_timer_add denial of service
Date: Wed, 09 Sep 2026 22:27:48 +0000
Message-ID: <521492.c5609599303@nixpkgs.nixlore.dev>
In-Reply-To: <521492@nixpkgs.nixlore.dev>
References: <521492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521492#issuecomment-5609599303
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4472 was fixed by 68ab28cd8, which stops the timer-pool exhaustion that made ausf_sbi_discover_and_send() return OGS_ERROR, and is in v2.8.0. both nixos-unstable and nixos-26.05 are on 2.8.0 now, so i'm closing this
