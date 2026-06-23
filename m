From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luksroot: preLVM = false not implemented for systemd-boot
Date: Tue, 23 Jun 2026 23:03:21 +0000
Message-ID: <459869.c4784217960@nixpkgs.nixlore.dev>
In-Reply-To: <459869@nixpkgs.nixlore.dev>
References: <459869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459869#issuecomment-4784217960
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that at least in the current version of NixOS this appears to be no longer an issue. Back in November I had issues with getting the system to boot properly though. Not sure what exactly the issue was I also changed the configuration a bit (loading additional kernel modules forcefully in stage 1 and such).
