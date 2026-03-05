From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security review team
Date: Thu, 05 Mar 2026 14:46:55 +0000
Message-ID: <494349.c4005587409@nixpkgs.nixlore.dev>
In-Reply-To: <494349@nixpkgs.nixlore.dev>
References: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349#issuecomment-4005587409
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Package inclusion criteria
> 
> In order to determine which packages to maintain, we needed to come up with some criteria for what constitutes a security-critical package. We decided that the main criterion is:
> 
> > **everything that runs as root, or more privileged, on a minimal NixOS system**
> 
> We also took the liberty to include some other packages we deem to be often-used and security-critical.
> ### List of packages
> #### Kernel
> 
>     * `linux`
> 
> 
> #### Boot stage 1
> 
>     * `busybox`
> 
>     * `util-linux`
> 
> 
> #### Boot stage 2
> 
>     * `acl`
> 
>     * `audit`
> 
>     * `bash`
> 
>     * `coreutils`
> 
>     * `glibc`
> 
>     * `openresolv`
> 
>     * `shadow`
> 
>     * `sqlite`
> 
>     * `systemd`
> 
> 
> #### Activation script
> 
>     * `findutils`
> 
>     * `gnugrep`
> 
>     * `kmod`
> 
>     * `perl`
> 
> 
> #### Systemd services with User=root
> 
>     * `attr`
> 
>     * `boehm-gc`
> 
>     * `iptables`
> 
>     * `libcap-ng`
> 
>     * `libsodium`
> 
>     * `logrotate`
> 
>     * `nix`
> 
>     * `zlib`
> 
> 
> #### Other important packages
> 
>     * `cacert`
> 
>     * `curl`
> 
>     * `gcc`
> 
>     * `git`
> 
>     * `llvm`
> 
>     * `openssh`
> 
>     * `openssl`
> 
>     * `rsync`
> 
> 
> Appendix: how we got the packages which match the criterion

I have a another thing to add to this, is would major browsers like google-chrome be added to this list? Because browsers like those are security heavy and are classified in nixpkgs "Security Critical" I would just assume this would be important as well.
