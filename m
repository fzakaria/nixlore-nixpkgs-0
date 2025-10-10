From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: migrate to rfc42-style settings
Date: Fri, 10 Oct 2025 12:07:23 +0000
Message-ID: <448955.c3389742381@nixpkgs.nixlore.dev>
In-Reply-To: <448955@nixpkgs.nixlore.dev>
References: <448955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448955#issuecomment-3389742381
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I think it would be nicer for users to have both `config` and `settings` options (and setting `config` takes precedence over `settings`), most importantly to make it backwards compatible.

Lots of services have both a `config` and `settings` file, which can be nice if the settingsFormat doesn't allow something, or if a user already has a config file from another distribution.
