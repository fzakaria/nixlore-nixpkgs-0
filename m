From: "qsevers23" <qsevers23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] dotnet: 10.0.0-rc.2.25502.107 -> 10.0.0, 9.0.10 -> 9.0.11, 8.0.21 -> 8.0.22
Date: Thu, 13 Nov 2025 12:21:23 +0000
Message-ID: <461120.c3527561892@nixpkgs.nixlore.dev>
In-Reply-To: <461120@nixpkgs.nixlore.dev>
References: <461120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461120#issuecomment-3527561892
X-GitHub-Login: qsevers23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this still marked as draft? Is there anything missing? Otherwise I would like to run `nixpkgs-review` on this.

I think I'm still missing a few file updates for the releases this week(release-info.json, deps.json). Using https://github.com/NixOS/nixpkgs/pull/452225 as a bit of a guide here and need to figure out where a few things come from. I was hoping to add a README to the dotnet pkg to help the next person who does this as well.

`nixpkgs-review` will more than likely fail, running it myself locally on `aarch64-darwin` ran into a few failures.
