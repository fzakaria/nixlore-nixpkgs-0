From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Thu, 25 Sep 2025 20:48:09 +0000
Message-ID: <444597.c3335895022@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3335895022
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed --piper in #446149.

I have some doubts about `ProcSubset` being the cause, given that ` systemd-run --user -p ProcSubset=pid --wait cat /proc/cpuinfo` works. 🤔
