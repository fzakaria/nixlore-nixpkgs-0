From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver-manager_6: include `watchdog`
Date: Thu, 12 Mar 2026 07:33:22 +0000
Message-ID: <498379.r3934533230@nixpkgs.nixlore.dev>
In-Reply-To: <498379@nixpkgs.nixlore.dev>
References: <498379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498379#pullrequestreview-3934533230
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, I think so.

The closure increase isn't big, ~0.6 MiB of `du` size.  Though the `extraFeatures` isn't very large either, ~2.6 MiB.  The whole closure is quite large now (~0.26 GiB), mostly due to the Python stuff (added since v6), though arguably most systems will already contain most of those packages through other dependencies.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
