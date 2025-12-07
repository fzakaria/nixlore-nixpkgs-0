From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: init at 1.0.29.0, nixos/immichframe: init module
Date: Sun, 07 Dec 2025 22:15:16 +0000
Message-ID: <463563.c3623579652@nixpkgs.nixlore.dev>
In-Reply-To: <463563@nixpkgs.nixlore.dev>
References: <463563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463563#issuecomment-3623579652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please add some systemd hardening
> 
> What's best practice? I was under the impression that DynamicUser is a decent start. Are there docs somewhere?

[Man page](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Sandboxing) and other NixOS modules
