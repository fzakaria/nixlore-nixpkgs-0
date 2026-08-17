From: "cowpride" <cowpride@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mautrix-meta: add new instagram mode, fix tests
Date: Mon, 17 Aug 2026 19:33:28 +0000
Message-ID: <549465.c5319319822@nixpkgs.nixlore.dev>
In-Reply-To: <549465@nixpkgs.nixlore.dev>
References: <549465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549465#issuecomment-5319319822
X-GitHub-Login: cowpride
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I am not able to build mautrix-meta any more, I suspect it is due to this merge since it seems that it fails at finding the directory for the new subpackage

```
building '/nix/store/hl8w5yrlzqq1jhlydvqx3pc9202c6n48-mautrix-meta-26.05.drv'...                                                                                                  
Running phase: unpackPhase                                                                                                                                                        
unpacking source archive /nix/store/yg9gggfzxxhp0hvwvvzvshidf99y879w-source                                                                                                       
source root is source                                                                                                                                                             
Running phase: patchPhase                                                                                                                                                         
Running phase: updateAutotoolsGnuConfigScriptsPhase                                                                                                                               
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/mautrix-meta
Building subPackage ./cmd/mautrix-instagram
stat /build/source/cmd/mautrix-instagram: directory not found
error: Cannot build '/nix/store/hl8w5yrlzqq1jhlydvqx3pc9202c6n48-mautrix-meta-26.05.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/n7mz08dd8dx3wrzajl0dfq247pinmxh6-mautrix-meta-26.05
```
