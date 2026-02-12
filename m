From: "BillCGutierrez" <BillCGutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-vdagent: Fails to start on QEMU/KVM guest (GNOME)
Date: Thu, 12 Feb 2026 08:04:16 +0000
Message-ID: <481078.c3889253988@nixpkgs.nixlore.dev>
In-Reply-To: <481078@nixpkgs.nixlore.dev>
References: <481078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481078#issuecomment-3889253988
X-GitHub-Login: BillCGutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manually calling spice-vdagent solves the problem temporary; the issue seems to be that spice-vdagent is being run before xwayland session creation
