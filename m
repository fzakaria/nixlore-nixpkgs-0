From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp: cpu controller for cgroup2 missing, cpu controller not available from start
Date: Sat, 05 Sep 2026 02:47:28 +0000
Message-ID: <548648.c5548842582@nixpkgs.nixlore.dev>
In-Reply-To: <548648@nixpkgs.nixlore.dev>
References: <548648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548648#issuecomment-5548842582
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also instead of modifying `/sys/fs/cgroup/cgroup.subtree_control` should we set `Delegate` in the service file instead?
> 
> https://discuss.cachyos.org/t/ananicy-cpp-service-isnt-starting-propperly-and-needs-to-be-restarted-manually-for-its-cgroup-settings-to-work/15690/6

I guess yeah.
