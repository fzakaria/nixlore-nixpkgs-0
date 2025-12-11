From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Thu, 11 Dec 2025 11:29:11 +0000
Message-ID: <453305.c3641485109@nixpkgs.nixlore.dev>
In-Reply-To: <453305@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#issuecomment-3641485109
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talked with @tfc about this yesterday: another plan for the test-driver is to implement more backends other than QEMU and this adds code that's specific to QEMU (e.g. cloud-hypervisor does uds to vsock on its own) into the driver. What's missing to get this done is to move this part into the Machine-class.

Not entirely sure in which order the changes land (also, because I'm not sure when I'll be able to allocate time on this again). But our common goal is to have this land in 26.05.
