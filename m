From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Wed, 04 Feb 2026 09:10:40 +0000
Message-ID: <485564.c3846227889@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#issuecomment-3846227889
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on my machine

```
********************************************************************                                                                                                        │
│*                                                                                                                                                                           │
│*   Running Collabora Office build configuration.                                                                                                                           │
│*                                                                                                                                                                           │
│********************************************************************                                                                                                        │
│                                                                                                                                                                            │
│checking build system type... x86_64-pc-linux-gnu                                                                                                                           │
│checking host system type... x86_64-unknown-linux-gnu                                                                                                                       │
│checking for product name... Collabora Office                                                                                                                               │
│checking for package version... 25.04.8.1                                                                                                                                   │
│checking for product version... 25.04                                                                                                                                       │
│checking for grep that handles long lines and -e... /nix/store/02vv0r262agf9j5n2y1gmbjvdf12zkl0-gnugrep-3.12/bin/grep                                                       │
│checking for egrep... /nix/store/02vv0r262agf9j5n2y1gmbjvdf12zkl0-gnugrep-3.12/bin/grep -E                                                                                  │
│checking for grep... (cached) /nix/store/02vv0r262agf9j5n2y1gmbjvdf12zkl0-gnugrep-3.12/bin/grep                                                                             │
│checking for GNU Make... /nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1/bin/make                                                                                 │
│checking for sed... /nix/store/ryz8kcrm2bxpccllfqlb7qldsfnqp5c2-gnused-4.9/bin/sed                                                                                          │
│checking whether to use link-time optimization... no                                                                                                                        │
│configure: VCL platform has a usable dynamic loading API: yes                                                                                                               │
│configure: VCL platform uses freetype+fontconfig: yes                                                                                                                       │
│configure: VCL platform uses headless plugin: yes                                                                                                                           │
│configure: VCL platform uses X11: yes                                                                                                                                       │
│checking for explicit AFLAGS... no                                                                                                                                          │
│checking for explicit CFLAGS... no                                                                                                                                          │
│checking for explicit CXXFLAGS... no                                                                                                                                        │
│checking for explicit OBJCFLAGS... no                                                                                                                                       │
│checking for explicit OBJCXXFLAGS... no                                                                                                                                     │
│checking for explicit LDFLAGS... no                                                                                                                                         │
│checking for x86_64-unknown-linux-gnu-gcc... gcc                                                                                                                            │
│checking whether the C compiler works... yes                                                                                                                                │
│checking for C compiler default output file name... a.out                                                                                                                   │
│checking for suffix of executables...                                                                                                                                       │
│checking whether we are cross compiling... no                                                                                                                               │
│checking for suffix of object files... configure: error: in '/build/core':                                                                                                  │
│configure: error: cannot compute suffix of object files: cannot compile                                                                                                     │
│See 'config.log' for more details                                                                                                                                           │
│build for libreoffice-25.04.8-1 failed in configurePhase with exit code 1                                                                                                   │
│To attach, run the following command:                                                                                                                                       │
│    sudo /nix/store/wzj06hgf7dr20jbxxicwj6whsxzpyaj4-attach/bin/attach 3463308                                                   
```
