From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: docker-in-docker fails on Linux Kernel (6.17)
Date: Tue, 21 Oct 2025 19:26:28 +0000
Message-ID: <451967.c3429106822@nixpkgs.nixlore.dev>
In-Reply-To: <451967@nixpkgs.nixlore.dev>
References: <451967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451967#issuecomment-3429106822
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with waydroid:

```bash
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2
 iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.                                                                                                                              
 Failed to setup waydroid-net.                                                       
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2                                                                      
 iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.                                 
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2
 iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2
 iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2                   
 iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2
 iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.                                   
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2
 iptables v1.8.11 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.                                                                                                                                                                                        
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2
 iptables v1.8.11 (legacy): can't initialize iptables table `nat': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.
 modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.17.2
 iptables v1.8.11 (legacy): can't initialize iptables table `mangle': Table does not exist (do you need to insmod?)
 Perhaps iptables or your kernel needs to be upgraded.          
```
