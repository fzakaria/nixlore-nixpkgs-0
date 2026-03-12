From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver-manager_6: include `watchdog`
Date: Thu, 12 Mar 2026 07:35:12 +0000
Message-ID: <498379.c4044632997@nixpkgs.nixlore.dev>
In-Reply-To: <498379@nixpkgs.nixlore.dev>
References: <498379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498379#issuecomment-4044632997
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically, in future we could utilize the resolver config passed to the NixOS service to estimate which dependencies are probably useful, but... seems like overkill and it would surely worsen the evaluation time measurably.
