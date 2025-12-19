From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: fix loading buildx plugin
Date: Fri, 19 Dec 2025 06:53:38 +0000
Message-ID: <468812.c3673823386@nixpkgs.nixlore.dev>
In-Reply-To: <468812@nixpkgs.nixlore.dev>
References: <468812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468812#issuecomment-3673823386
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks docker_25, patch doesn't apply https://github.com/docker/cli/blob/25.0/cli-plugins/manager/manager_unix.go

does nixpkgs-review not catch that?
