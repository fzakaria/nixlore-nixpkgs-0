From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Sat, 04 Apr 2026 15:01:33 +0000
Message-ID: <506626.c4187240123@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-4187240123
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it running on my machine, need some real-world testing. Any suggestions appreciated.

Note that you may see `Open /proc/sys/kernel/sched_itmt_enabled failed` warning, it's likely an unsupported feature now, see https://github.com/intel/intel-lpmd/issues/71.
