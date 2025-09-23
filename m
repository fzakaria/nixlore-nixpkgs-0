From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Tue, 23 Sep 2025 14:16:34 +0000
Message-ID: <444597.c3324215951@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3324215951
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is likely coming from here: 

https://github.com/pytorch/cpuinfo/blob/877328f188a3c7d1fa855871a278eb48d530c4c0/src/x86/linux/init.c#L208-L211

Can you run `cpu-info` from the cpuinfo package and see if it breaks as well?
