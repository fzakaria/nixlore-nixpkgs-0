From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfsam-basic: UncaughtExceptionLogger when Starting Application
Date: Wed, 22 Oct 2025 13:57:40 +0000
Message-ID: <453783.c3432504499@nixpkgs.nixlore.dev>
In-Reply-To: <453783@nixpkgs.nixlore.dev>
References: <453783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453783#issuecomment-3432504499
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've tried running:
``` nix run github:NixOS/nixpkgs/nixos-25.05#pdfsam-basic```and it seems to be working just fine. Do you still experience the issue?
```
$ nix run github:NixOS/nixpkgs/nixos-25.05#pdfsam-basic 

INFO 15:53:55.935 org.pdfsam.gui.PdfsamApp.init [JavaFX-Launcher] Starting...
INFO 15:53:56.131 org.sejda.core.context.DefaultSejdaConfiguration.<init> [JavaFX Application Thread] Configuring Sejda 5.1.10
INFO 15:53:56.819 org.pdfsam.gui.PdfsamApp.start [JavaFX Application Thread] Started in 0 seconds
INFO 15:53:56.927 org.pdfsam.service.update.UpdatesController.lambda$checkForUpdates$0 [updates-checker-thread] PDFsam 5.4.0 is available for download
INFO 15:54:00.112 org.pdfsam.gui.PdfsamApp.stop [JavaFX Application Thread] Closing PDFsam...

```
