From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Thu, 04 Dec 2025 00:22:25 +0000
Message-ID: <440422.c3609378931@nixpkgs.nixlore.dev>
In-Reply-To: <440422@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#issuecomment-3609378931
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'd love to see this PR land. I was wondering why this PR is creating multiple new services instead of just adding the various targets (`systemd-suspend-then-hibernate.service` and `systemd-hybrid-sleep.service`) to the `before` and `requireBy` lists for the existing `nvidia-suspend` and `nvidia-hibernate` services?
