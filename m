From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ec2-data: sshd.service -> sshd-keygen.service
Date: Sat, 20 Sep 2025 06:55:11 +0000
Message-ID: <444040.c3314658268@nixpkgs.nixlore.dev>
In-Reply-To: <444040@nixpkgs.nixlore.dev>
References: <444040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444040#issuecomment-3314658268
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I'm fine merging this for now. Little risk. But I'm just giving you a heads up that I have no interest in maintaining this in the official AMI going forward and at some point i might remove it.

My suggestion would be we keep the module around if you want to maintain it and it's not hard to build a custom AMI that includes the module. 

I will give you a heads up and ask you for review when i decide i want to remove it from the AMI. So you have the time to react and i dont break your workflow unexpectedly
