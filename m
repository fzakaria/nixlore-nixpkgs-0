From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS Shared NF-profile nnrf-handler.c handle_scp_info out-of-bounds write
Date: Wed, 09 Sep 2026 22:01:01 +0000
Message-ID: <526332.c5609336739@nixpkgs.nixlore.dev>
In-Reply-To: <526332@nixpkgs.nixlore.dev>
References: <526332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526332#issuecomment-5609336739
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4468 was fixed by a51df637a ("sbi: fix heap/stack buffer overflow in PLMN list and SCP domain parsing") which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
