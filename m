From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Mon, 29 Sep 2025 13:10:35 +0000
Message-ID: <444597.c3346852247@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3346852247
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt is it possible that the `--user` version works because the user instance of systemd doesn't have enough permissions to actually enforce `ProcSubset=pid`?
