From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sat, 03 Oct 2026 13:29:25 +0000
Message-ID: <566932.c5969632675@nixpkgs.nixlore.dev>
In-Reply-To: <566932@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#issuecomment-5969632675
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter the relaxing of the node to 26.x is exactly what breaks both `x86_64-linux` and `aarch64-linux` in the `nixpkgs-review-gha` I run 5 days ago. The logs are quite extensive so I shared the link of Github Actions with full logs in https://github.com/NixOS/nixpkgs/pull/566932#issuecomment-5872763717 if you go to the path on the image below you will see the failures
https://github.com/user-attachments/assets/2f259ebb-6f06-475f-b8f5-beec5964ec0e
