From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.cli.toCommandLine - handle format with space separator
Date: Tue, 23 Dec 2025 11:15:19 +0000
Message-ID: <473224.c3686252969@nixpkgs.nixlore.dev>
In-Reply-To: <473224@nixpkgs.nixlore.dev>
References: <473224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473224#issuecomment-3686252969
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `sep = null;` rather than `sep = " ";` to get `[ "--a" "1" ]`, but I suppose the documentation could be clearer about how option formats work. `toCommandLineGNU(Shell)` should work in the majority of use cases, but I'm not sure if this is the case for `slurmctld`.
