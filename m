From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: refactor variants into package set
Date: Thu, 21 May 2026 15:59:52 +0000
Message-ID: <522698.c4510101934@nixpkgs.nixlore.dev>
In-Reply-To: <522698@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698#issuecomment-4510101934
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we push cloud-hypervisor back to being an override, wouldn't that necessitate much of the complexity being pushed back into the generic OVMF package? Similar to what this PR does?

by-name not supporting complex package sets is a limitation in that design, and I don't feel compelled to spread files across directories to accommodate.
