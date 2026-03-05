From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20260110 -> 20260221
Date: Thu, 05 Mar 2026 08:50:34 +0000
Message-ID: <492846.c4003389296@nixpkgs.nixlore.dev>
In-Reply-To: <492846@nixpkgs.nixlore.dev>
References: <492846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492846#issuecomment-4003389296
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduced a regression that prevents devices with AMD NPUs from entering sleep states, leading to battery drain and overheating for closed laptops (whether or not one is actually trying to use the NPU). Please consider applying upstream’s post-release fix:

- #496819
