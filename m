From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: skip documentation tests
Date: Thu, 10 Sep 2026 16:34:36 +0000
Message-ID: <560020.c5622081787@nixpkgs.nixlore.dev>
In-Reply-To: <560020@nixpkgs.nixlore.dev>
References: <560020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560020#issuecomment-5622081787
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to this error?
```bash
building the system configuration...                                                                                                                                                         
error: Cannot build '/nix/store/plbagir6kidhgajahzggscf0dm95x315-python3.12-inline-snapshot-0.34.2.drv'.                                                                                     
       Reason: builder failed with exit code 1.                                                                                                                                              
       Output paths:                                                                                                                                                                         
         /nix/store/8f601nmgx1a5vvvvm77nxsmcd99gq8k3-python3.12-inline-snapshot-0.34.2-dist                                                                                                  
         /nix/store/9qi9j3i3l5xlvqzvv414ggp23n079csc-python3.12-inline-snapshot-0.34.2                                                                                                       
       Last 25 log lines:                                                                                                                                                                    
       >                                                                                                                                                                                     
       >
       >     4. The new code fragments are formatted with black if it is installed.
       >
       >         !!! note
       >             Black is an optional dependency since inline-snapshot v0.19.0.
       >             You can install it with:
       >             ``` sh
       >             pip install inline-snapshot[black]
       >             ```
       >
       >     5. The whole file is formatted
       >         * with black if it was formatted with black before.
       >
       >             !!! note
       >                 The black formatting of the whole file could not work for the following reasons:
       >
       >                 1. black is configured with cli arguments and not in a configuration file.<br>
       >                    **Solution:** configure black in a [configuration file](https://black.readthedocs.io/en/stable/usage_and_configuration/the_basics.html#configuration-via-a-file)
       >                 2. inline-snapshot uses a different black version.<br>
       >                    **Solution:** specify which black version inline-snapshot should use by adding black with a specific version to your dependencies.
       >                 3. black is not installed. Black is an optional dependency since inline-snapshot v0.19.0
       >
       >         * or with the [format-command][format-command] if you defined one.
       > ====== 3 failed, 1402 passed, 7 skipped, 32 warnings in 412.83s (0:06:52) ======
       For full logs, run:
         nix log /nix/store/plbagir6kidhgajahzggscf0dm95x315-python3.12-inline-snapshot-0.34.2.drv
```
