From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: document settings related to passwords and secrets
Date: Wed, 23 Jul 2025 11:25:05 +0000
Message-ID: <425912.c3107232749@nixpkgs.nixlore.dev>
In-Reply-To: <425912@nixpkgs.nixlore.dev>
References: <425912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425912#issuecomment-3107232749
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose to leave this PR as-is and I'll make the `ldap_user_pass_file` setting required in the "bump" PR #425918 which I will also update to use version 0.6.2 when it's out.

sounds good to me. there are more warnings that might be good to have, like e.g. when using non - `*_file` versions of setting secrets, which will expose them in `/nix/store`, but this is in a good state now, afaict.
