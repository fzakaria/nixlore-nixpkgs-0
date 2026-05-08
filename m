From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Fri, 08 May 2026 19:25:00 +0000
Message-ID: <453305.c4409232762@nixpkgs.nixlore.dev>
In-Reply-To: <453305@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#issuecomment-4409232762
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't ssh-generator the server-side though? I.e. it only sees the vsock and I'm not even sure if the vsock CID is necessarily the same when both host and guest would be using vsock instead of an UDS.

Or am I misunderstanding what you're trying to achieve?
