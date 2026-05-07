From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Thu, 07 May 2026 05:27:28 +0000
Message-ID: <453305.c4394355904@nixpkgs.nixlore.dev>
In-Reply-To: <453305@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#issuecomment-4394355904
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd sadly still prints `ssh vsock%3` to the console via https://github.com/systemd/systemd/blob/74338c0bb000cd805a87ce355478c5a0eae113b9/src/ssh-generator/ssh-issue.c#L84
