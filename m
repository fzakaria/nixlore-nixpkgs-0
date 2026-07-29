From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.dbt-semantic-interfaces: drop
Date: Wed, 29 Jul 2026 15:22:54 +0000
Message-ID: <517105.c5119891614@nixpkgs.nixlore.dev>
In-Reply-To: <517105@nixpkgs.nixlore.dev>
References: <517105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517105#issuecomment-5119891614
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the reason, yes. dbt would have to drop this dependency to continue working.
Optionally you can try to use dbt from `python313Packages`
