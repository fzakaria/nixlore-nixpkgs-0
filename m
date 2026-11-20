From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsync: fix pkgsStatic build
Date: Fri, 20 Nov 2026 18:02:19 +0000
Message-ID: <586590.c7046894914@nixpkgs.nixlore.dev>
In-Reply-To: <586590@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590#issuecomment-7046894914
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode This PR now only contains the `pkgsStatic` fixes against staging (IDN/`-lunistring`, `t_acl` snprintf workaround, skipping `hardlinks-emlink-recovery` when cross-compiling). The `pkgsStatic` checks still need `locale` from #590650, so they'll pass once staging-next is merged back into staging.
