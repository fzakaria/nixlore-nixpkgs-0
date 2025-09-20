From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ec2-data: sshd.service -> sshd-keygen.service
Date: Sat, 20 Sep 2025 09:32:55 +0000
Message-ID: <444040.c3314856004@nixpkgs.nixlore.dev>
In-Reply-To: <444040@nixpkgs.nixlore.dev>
References: <444040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444040#issuecomment-3314856004
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does NixOps handle platforms where it can't pre-provision host keys through user-data? E.g. a bare metal server?

Does this actually break NixOps or is this just annoying because you now need to explicitly accept host keys?

If its the latter than i disagree this is a breaking change.
