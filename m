From: "hpenney2" <hpenney2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.spectacle: segfault upon saving video recording
Date: Fri, 20 Mar 2026 02:48:38 +0000
Message-ID: <464035.c4095068800@nixpkgs.nixlore.dev>
In-Reply-To: <464035@nixpkgs.nixlore.dev>
References: <464035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464035#issuecomment-4095068800
X-GitHub-Login: hpenney2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue that I and @ptem were referencing seems to have spontaneously stopped as of updating to b40629efe5d6ec48dd1efba650c797ddbd39ace0 on nixos-unstable, perhaps implying a side effect?

The originally bug that this issue is for still occurs, however it now produces SIGABRT instead of SIGSEGV for me. Saving with `Meta` + `R` does not bring up the preview window and saves successfully, but ending the recording from the system tray *does* and crashes Spectacle.
