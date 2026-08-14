From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: Expose soju.conf in /etc
Date: Fri, 14 Aug 2026 23:48:01 +0000
Message-ID: <552720.c5299267895@nixpkgs.nixlore.dev>
In-Reply-To: <552720@nixpkgs.nixlore.dev>
References: <552720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552720#issuecomment-5299267895
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think ease of debugging is a reason to add an extra symlink in /etc. If you want to know which config file soju is using, just inspect the systemd service and look at the ExecStart line.
