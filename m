From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 06:43:49 +0000
Message-ID: <579810.c6462553752@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6462553752
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ coredumpctl info
           PID: 42214 (.reaper-wrapped)
           TID: 42214 (.reaper-wrapped)
           UID: 1000 (kei)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2026-10-28 08:31:15 +08 (6h ago)
  Command Line: /run/current-system/sw/bin/reaper
    Executable: /nix/store/jiixgxa52wb1qpqmsbx4ya6lp1mk5flq-reaper-7.82/opt/REAPER/.reaper-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole-5842.scope/tab(19579).scope
          Unit: user@1000.service
     User Unit: app-org.kde.konsole-5842.scope
         Slice: user-1000.slice
     Owner UID: 1000 (kei)
       Boot ID: 2bad6eaff5a24030b43f3790d79c0179
    Machine ID:  
      Hostname: substrate
       Storage: /var/lib/systemd/coredump/core.\x2ereaper-wrapped.1000.2bad6eaff5a24030b43f3790d79c0179.42214.1793147475000000.zst (present)
  Size on Disk: 67.6K
       Message: Process 42214 (.reaper-wrapped) of user 1000 dumped core.
                
                Stack trace of thread 42214:
                #0  0x000075df1f6e6a74 dl_main (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25a74)
                #1  0x000075df1f6e3630 _dl_sysdep_start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x22630)
                #2  0x000075df1f6e4ee1 _dl_start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x23ee1)
                #3  0x000075df1f6e3be8 _start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x22be8)
                ELF object binary architecture: AMD x86-64
```
