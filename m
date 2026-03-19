From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Thu, 19 Mar 2026 19:00:16 +0000
Message-ID: <501336.c4092595336@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4092595336
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah i think it might be an issue when upgrading from a previous libvirt version. I tested enabling virt-manager/libvirtd on a pc with latest unstable which didn't have it enabled at any previous point and it worked there without issues. 
But on my main pc and server, which already had virt-manager/libvirtd, it didn't work after updating.
