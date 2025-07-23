From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-flutter : (not working) ModuleNotFoundError: No module named 'smartcard.pcsc.PCSCContext'
Date: Wed, 23 Jul 2025 21:26:54 +0000
Message-ID: <427416.c3110219732@nixpkgs.nixlore.dev>
In-Reply-To: <427416@nixpkgs.nixlore.dev>
References: <427416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427416#issuecomment-3110219732
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesnt load for me as well running unstable,

```
>yubioath-flutter

(com.yubico.yubioath:13286): Atk-CRITICAL **: 17:25:16.166: atk_socket_embed: assertion 'plug_id != NULL' failed
Gdk-Message: 17:25:16.370: Unable to load  from the cursor theme
17:25:16.377 [desktop.init] INFO: Logging initialized, outputting to stderr
17:25:16.379 [desktop.init] INFO: Window hidden on startup: false
17:25:16.379 [desktop.init] INFO: Starting Helper subprocess: /nix/store/0fnc10p3ca0yk5sp514s2xh44w0vsmsp-yubioath-flutter-7.2.3/app/yubioath-flutter/helper/authenticator-helper
17:25:16.384 [desktop.init] INFO: Helper process started
17:25:16.385 [main] INFO: Running Yubico Authenticator...
{app_version: 7.2.3, dart: 3.8.1 (stable) (Wed May 28 00:47:25 2025 -0700) on "linux_x64", os: linux, os_version: Linux 6.15.7 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jul 17 16:44:05 UTC 2025}
fish: Job 1, 'yubioath-flutter' terminated by signal SIGSEGV (Address boundary error)
```
