From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvirt: remove unneeded inputs + cleanup
Date: Thu, 26 Nov 2026 12:52:23 +0000
Message-ID: <563882.c7192572130@nixpkgs.nixlore.dev>
In-Reply-To: <563882@nixpkgs.nixlore.dev>
References: <563882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563882#issuecomment-7192572130
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to comment that libvirt-python is still failing on Darwin. But this is a flaky build issue. The python3.13 version was failing with the exact same message as previously, but after another attempt it worked. Before merging this could you please review the AI/automation policy and check the boxes in the PR description.
