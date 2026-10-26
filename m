From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: make work for bazel_8 and bazel_9
Date: Mon, 26 Oct 2026 07:09:19 +0000
Message-ID: <578925.c6410317770@nixpkgs.nixlore.dev>
In-Reply-To: <578925@nixpkgs.nixlore.dev>
References: <578925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578925#issuecomment-6410317770
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Examples how this now  can be used to compile projects with bazel_9.
It also simplifies these packages as they don't have a different hash per platform anymore. Also, the manual removing of sh_configure~local_config_shell is not needed anymore as this is now fixed in this PR

  * [bant](https://github.com/hzeller/nixpkgs/commit/ea1e0361cae7567438f93774ac521a905ceb2de6)
  * [verible](https://github.com/hzeller/nixpkgs/commit/bc5c6bfaa5c05fca58b519200fca1e21b04ed369)
  * [perf_data_converter](https://github.com/hzeller/nixpkgs/commit/98a299a18ef7c0dfe8b01b072aa2105fc7099ba7)
