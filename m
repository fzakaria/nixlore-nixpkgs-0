From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove aes_generic usage
Date: Sun, 29 Mar 2026 21:37:46 +0000
Message-ID: <504812.c4151140587@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4151140587
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regardless, if someone is specifying that manually, it will break when updating to 7.0. This allows for a deprecation warning for users to make these changes without breaking installations

If someone is specifying it on their end, they would be responsible for the breakage though, right? The responsibility of (for example) luksroot is to provide the base set of kernel modules needed to make luks work, not to provide warnings to users for unrelated modules they might load.
