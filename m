From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh{,_hpn,_gssapi}: use PAM_RHOST patch from fedora
Date: Mon, 04 Aug 2025 11:56:11 +0000
Message-ID: <430737.c3150312964@nixpkgs.nixlore.dev>
In-Reply-To: <430737@nixpkgs.nixlore.dev>
References: <430737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430737#issuecomment-3150312964
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch looks simple enough (presumably, the timeout is for DNS resolution of "UNKNOWN")?

In any case, while it's a nice QoL improvement, I'd like to see this upstreamed. (Can we figure out why this has been sitting for a couple years upstream instead of just YOLOing things [like Fedora previously did?](https://www.redhat.com/en/blog/urgent-security-alert-fedora-40-and-rawhide-users))
