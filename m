From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Drop hardcoded default secret
Date: Thu, 19 Feb 2026 10:17:25 +0000
Message-ID: <484374.c3926205326@nixpkgs.nixlore.dev>
In-Reply-To: <484374@nixpkgs.nixlore.dev>
References: <484374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484374#issuecomment-3926205326
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I think this PR warrants at least a release notes entry and a post in the nixos-unstable breaking changes dicourse thread, since a basic grafana configuration will fail to evaluate if a secret key wasn't explicitly defined.

Furthermore, it seems there is currently [no way to rotate the secret_key](https://github.com/grafana/grafana/issues/62737#issuecomment-3154444240), which I think is an important thing to mention for existing users of the module.
