From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Wed, 24 Sep 2025 07:58:21 +0000
Message-ID: <444597.c3327087658@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3327087658
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
❯ nix shell nixpkgs#cpuinfo --command "cpu-info" | head
Packages:
	0: AMD EPYC 7402P 24-Core
Microarchitectures:
	48x Zen 2
Cores:
	0: 1 processor (0), AMD Zen 2
	1: 1 processor (1), AMD Zen 2
	2: 1 processor (2), AMD Zen 2
	3: 1 processor (3), AMD Zen 2
	4: 1 processor (4), AMD Zen 2
```

Seems to be working fine 🤷
