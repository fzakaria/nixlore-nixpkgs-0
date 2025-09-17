From: "abdelq" <abdelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Supporting containers in GitHub runners
Date: Wed, 17 Sep 2025 04:03:20 +0000
Message-ID: <442946.c3301225592@nixpkgs.nixlore.dev>
In-Reply-To: <442946@nixpkgs.nixlore.dev>
References: <442946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442946#issuecomment-3301225592
X-GitHub-Login: abdelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be beneficial to use
https://github.com/actions/runner/blob/main/docs/adrs/1891-container-hooks.md
to set the user be the same as the service dynamic user and a volume mount on `/nix`

https://docs.github.com/en/actions/how-tos/manage-runners/self-hosted-runners/customize-containers
