From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whosthere: init at 0.2.1
Date: Sat, 24 Jan 2026 11:55:20 +0000
Message-ID: <483331.c3794526300@nixpkgs.nixlore.dev>
In-Reply-To: <483331@nixpkgs.nixlore.dev>
References: <483331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483331#issuecomment-3794526300
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-483331-1]$ nix-build nixpkgs -A whosthere.tests
this derivation will be built:
  /nix/store/d0qgiqgrh8ifdr8m3l7ibjhj8w0zvksk-whosthere-0.2.1-test-version.drv
building '/nix/store/d0qgiqgrh8ifdr8m3l7ibjhj8w0zvksk-whosthere-0.2.1-test-version.drv'...
whosthere --version returned a non-zero exit code.
Error: unknown flag: --version
Usage:
  whosthere [flags]
  whosthere [command]

Available Commands:
  daemon      Run whosthere in daemon mode with an HTTP API
  help        Help about any command
  scan        Run network scanners standalone for debugging/experimentation
  version     Print the version and exit

Flags:
  -c, --config-file string   Path to config file.
  -h, --help                 help for whosthere
      --pprof-port string    Port for pprof HTTP server for debugging and profiling purposes (e.g., 6060)

```
It turns out `whosthere` does not have a `--version` flag???? My bad, I shouldn't have suggested that.
