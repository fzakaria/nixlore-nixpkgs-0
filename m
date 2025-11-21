From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch instance-id in ec2 metadata fetcher
Date: Fri, 21 Nov 2025 09:26:20 +0000
Message-ID: <463679.c3562140887@nixpkgs.nixlore.dev>
In-Reply-To: <463679@nixpkgs.nixlore.dev>
References: <463679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463679#issuecomment-3562140887
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can merge it but I'm planning to remove the metadata fetcher completely in the future. 

Instead, the `ec2-metadata` CLI tool is available in the AMI that can be used to talk to the IMDS and fetch this info and is maintained by AWS itself.

I  highly suggest using that instead of relying in the metadata file
