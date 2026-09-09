From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS NRF conv.c yuarel_parse denial of service
Date: Wed, 09 Sep 2026 22:01:09 +0000
Message-ID: <519394.c5609338331@nixpkgs.nixlore.dev>
In-Reply-To: <519394@nixpkgs.nixlore.dev>
References: <519394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519394#issuecomment-5609338331
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4457 was fixed by a51df637a ("sbi: fix heap/stack buffer overflow in PLMN list and SCP domain parsing") which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
