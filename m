From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adw-bluetooth: init at 1.0.0
Date: Wed, 03 Dec 2025 18:56:43 +0000
Message-ID: <467511.c3608339135@nixpkgs.nixlore.dev>
In-Reply-To: <467511@nixpkgs.nixlore.dev>
References: <467511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467511#issuecomment-3608339135
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to fail to start bluetooth. But it can enable and disable it afterwards:
```sh
Gjs-Message: 19:56:05.913: JS LOG: Error occurred setting adapter power: Gio.IOErrorEnum: GDBus.Error:org.bluez.Error.Failed: Failed
```
