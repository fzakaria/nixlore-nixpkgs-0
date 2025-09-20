From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ec2-data: sshd.service -> sshd-keygen.service
Date: Sat, 20 Sep 2025 09:03:49 +0000
Message-ID: <444040.c3314828721@nixpkgs.nixlore.dev>
In-Reply-To: <444040@nixpkgs.nixlore.dev>
References: <444040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444040#issuecomment-3314828721
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay so I'm fine merging this for now. Little risk. But I'm just giving you a heads up that I have no interest in maintaining this in the official AMI going forward and at some point i might remove it.

I would be fine with taking over maintenance until it's truly not needed anymore. It would feel unfortunate to break it before there's a good migration path for NixOps users, especially when one is in the works.

> My suggestion would be we keep the module around if you want to maintain it and it's not hard to build a custom AMI that includes the module. 

We already do, so we'll manage either way.
