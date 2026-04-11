From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: 0-unstable-2025-11-15 -> 0-unstable-2026-04-11, disable strictflexarrays1 to fix build
Date: Sat, 11 Apr 2026 22:50:32 +0000
Message-ID: <509090.c4230320826@nixpkgs.nixlore.dev>
In-Reply-To: <509090@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090#issuecomment-4230320826
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compile time, yes — during the OW build itself. The `cc` in the log is the bootstrapped OW compiler (wcc386), not GCC. It crashes when compiling OW's own C runtime.

…so at *run*-time then. Cus *an* OW is built, and it's trying to compile smth. And the binary that got bootstrapped during the build would be named `bwcc386`, not `wcc386`.

"—"… :unamused:
