From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd: systemd-tmpfiles symlink-redirected arbitrary file overwrite via a chase_safe root-to-unprivileged ownership transition bypass
Date: Fri, 24 Jul 2026 20:47:19 +0000
Message-ID: <544974.c5074246979@nixpkgs.nixlore.dev>
In-Reply-To: <544974@nixpkgs.nixlore.dev>
References: <544974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544974#issuecomment-5074246979
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linked rhbz report says this was filed in error, and the red hat cve link 404's. is this still classified as a cve that needs fixing?

Edit: Also marked rejected in the NVD. Closing, since I don't think we have a patch available for this right now. Also, according to rhbz, this predates the reported origin by quite a while, so this probably needs an upstream patch anyways.
