From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2: add pcrphase services
Date: Sun, 03 May 2026 21:31:20 +0000
Message-ID: <491564.c4367221181@nixpkgs.nixlore.dev>
In-Reply-To: <491564@nixpkgs.nixlore.dev>
References: <491564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491564#issuecomment-4367221181
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why? this is useful in general no? we support running measured-uki's without lanzaboote in nixpkgs.

It seems to me like a policy decision to enable these measurements (and thus to extend PCR11 in a specific way) and therefore would only make sense if you also take care of the lifecycle of these measurements. However, it's fair enough that people would build their own workflow on top of vanilla UKIs for example and use the phases for that.
