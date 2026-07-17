From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Fri, 17 Jul 2026 09:59:52 +0000
Message-ID: <501336.c5001821743@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-5001821743
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau: Ok, so you are using impermanence. I think we've established that /etc/machine-id needs to persisted or you'll get this issue. But apparently there's a way to get this issue without impermanence ([comment](https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4912552253)), so that's what we need a reproducer for. (I for example, am not affected, but I don't know why.)
