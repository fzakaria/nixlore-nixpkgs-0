From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snpeff: symlink to camelCase
Date: Thu, 24 Jul 2025 10:01:48 +0000
Message-ID: <425595.c3112847263@nixpkgs.nixlore.dev>
In-Reply-To: <425595@nixpkgs.nixlore.dev>
References: <425595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425595#issuecomment-3112847263
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @jbedo. I agree it would be better to fix nf-core issue. For reference, we create a flake to install all dependencies of an nf-core pipeline [here](https://github.com/apraga/reproducible-sarek-germline/) and wanted to contribute as much as possible upstream.

Are there other people interested in this ? Otherwise, I'll close this PR and try with `nf-core` (but I don't believe it will be accepted...).
