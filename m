From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: document settings related to passwords and secrets
Date: Wed, 23 Jul 2025 10:40:17 +0000
Message-ID: <425912.c3106937368@nixpkgs.nixlore.dev>
In-Reply-To: <425912@nixpkgs.nixlore.dev>
References: <425912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425912#issuecomment-3106937368
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw in an ulterior version of LLDAP, [this commit](https://github.com/lldap/lldap/commit/f41742763535ac343bcb1fca40d35f28cfd8bbe9) makes it mandatory to set the LLDAP password. I propose to leave this PR as-is and I'll make the `ldap_user_pass_file` setting required in the "bump" PR https://github.com/NixOS/nixpkgs/pull/425918 which I will also update to use version 0.6.2 when it's out.
