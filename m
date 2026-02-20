From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 6.18.3: MT7925 WiFi driver missing (regression from 6.18.2)
Date: Fri, 20 Feb 2026 21:23:00 +0000
Message-ID: <477924.c3937221841@nixpkgs.nixlore.dev>
In-Reply-To: <477924@nixpkgs.nixlore.dev>
References: <477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477924#issuecomment-3937221841
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you dual boot with Windows - there are a lot of places where they recommend tuning off Fast Boot in Windows as a workaround (i.e. `powercfg /h off` to fully turn of hibernation and such). That didn't work for me.
But what did actually help was booting into Windows, going into Device Manager, and in the Network Adapter setting `Power Saving` to `Disabled`. It works with Linux 6.19.1 for me.
