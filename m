From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Wed, 24 Jun 2026 21:40:12 +0000
Message-ID: <533439.r4566191530@nixpkgs.nixlore.dev>
In-Reply-To: <533439@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#pullrequestreview-4566191530
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please expand on why we would want that in the first place, please?

This seems like we're suppressing errors, but only to have a subtly broken system after a switch. I'd actually prefer the additional time from VMs over subtly broken test-environments that don't even match what you'd have in any real-world scenario tbh.
