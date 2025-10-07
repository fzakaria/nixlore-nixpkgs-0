From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amazon-ec2-utils: replace `util-linux` with `util-linuxMinimal`
Date: Tue, 07 Oct 2025 12:19:19 +0000
Message-ID: <441974.c3376637525@nixpkgs.nixlore.dev>
In-Reply-To: <441974@nixpkgs.nixlore.dev>
References: <441974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441974#issuecomment-3376637525
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

The idea behind this PR was to reduce in size the closure of `amazon-ec2-utils`, without knowing any context. At NixCon, Arian added some context to this PR and got the confirmation that `amazon-ec2-utils` shouldn't be used elsewhere than on NixOS, therefore, there's no need of a such a PR. Going to close this.

Thanks for your feedback!
