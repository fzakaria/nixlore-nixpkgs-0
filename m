From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS NGAP PathSwitchRequest Message ngap-handler.c improper authentication
Date: Wed, 09 Sep 2026 22:23:21 +0000
Message-ID: <527022.c5609558240@nixpkgs.nixlore.dev>
In-Reply-To: <527022@nixpkgs.nixlore.dev>
References: <527022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527022#issuecomment-5609558240
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4393 was fixed by a188e36b1 ("ngap, s1ap: preserve UE security capabilities on path switch"), which stops the AMF overwriting its stored UE security capabilities with the values from PathSwitchRequest (per TS 33.501), and is in v2.8.0. both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
