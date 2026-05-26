From: "bk-debug" <bk-debug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix config file name
Date: Tue, 26 May 2026 12:31:39 +0000
Message-ID: <523046.c4544055851@nixpkgs.nixlore.dev>
In-Reply-To: <523046@nixpkgs.nixlore.dev>
References: <523046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523046#issuecomment-4544055851
X-GitHub-Login: bk-debug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for answering.
Then I would strongly suggest removing this option in the module completely:
https://github.com/NixOS/nixpkgs/pull/523046/changes#diff-3b89fcef32a9faed418bad76eefb12e5e0ef5c04611ccedbe90dce43d475eed7R119

Right now the module leaves the impression it wants to support a custom name but isn't working, as the config file name is not changed.
