From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilite: move plugins to passthru
Date: Fri, 24 Apr 2026 21:43:28 +0000
Message-ID: <513119.c4316589392@nixpkgs.nixlore.dev>
In-Reply-To: <513119@nixpkgs.nixlore.dev>
References: <513119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513119#issuecomment-4316589392
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the PR! However, I'm not sure that I understand why you think this is needed? As far as I know most plugin related things are managed in top-level scopes, eg. vimPlugins etc

The current way of doing plugins works just fine, why change it?
