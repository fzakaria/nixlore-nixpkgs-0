From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ec2-data: sshd.service -> sshd-keygen.service
Date: Thu, 13 Nov 2025 11:44:57 +0000
Message-ID: <444040.c3527429851@nixpkgs.nixlore.dev>
In-Reply-To: <444040@nixpkgs.nixlore.dev>
References: <444040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444040#issuecomment-3527429851
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems NixOps 4 is going another way and will get the host key through the serial console. This is much more in-line with what I Want: https://github.com/NixOS/nixpkgs/pull/442408

I will thus be removing the ssh host key pre-provisioning capability soon
