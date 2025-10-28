From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Tue, 28 Oct 2025 20:15:43 +0000
Message-ID: <455663.c3458303281@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-3458303281
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git checkout d5faa84122bc0a1fd5d378492efce4e289f8eac1
$ nix-build -A vulnix
$ ./result/bin/vulnix --help
Usage: vulnix [OPTIONS] [PATH]...

Options:
  -S, --system                    Scan the current system.
  -G, --gc-roots                  Scan all active GC roots (including old
                                  ones).
  -p, --profile PATH              Scan this profile (eg: ~/.nix-profile)
  -f, --from-file FILENAME        Read derivations from file
  -w, --whitelist TEXT            Load whitelist from file or URL (may be
                                  given multiple times).
  -W, --write-whitelist FILENAME  Write TOML whitelist containing current
                                  matches.
  -c, --cache-dir DIRECTORY       Cache directory to store parsed archive
                                  data. Default: ~/.cache/vulnix
  -r, --requisites / -R, --no-requisites
                                  Yes: determine transitive closure. No:
                                  examine just the passed derivations
                                  (default: yes).
  -C, --closure                   Examine the closure of an output path
                                  (runtime dependencies). Implies --no-
                                  requisites.
  -m, --mirror TEXT               Mirror to fetch NVD archives from. Default:
                                  https://github.com/fkie-cad/nvd-json-data-
                                  feeds/releases/latest/download/.
  -j, --json / --no-json          JSON vs. human readable output.
  -s, --show-whitelisted          Shows whitelisted items as well
  -D, --show-description          Show descriptions of vulnerabilities
  -v, --verbose                   Increase output verbosity (up to 2 times).
  -V, --version                   Print vulnix version and exit.
  --default-whitelist / --no-default-whitelist
                                  (obsolete; kept for compatibility reasons)
  -F, --notfixed                  (obsolete; kept for compatibility reasons)
  --help                          Show this message and exit.
```
