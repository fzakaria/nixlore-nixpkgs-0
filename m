From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulwark: 1.12.0 -> 1.13.0
Date: Sun, 11 Oct 2026 12:15:37 +0000
Message-ID: <572164.c6108917028@nixpkgs.nixlore.dev>
In-Reply-To: <572164@nixpkgs.nixlore.dev>
References: <572164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572164#issuecomment-6108917028
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I set `NODE_OPTIONS="--max-old-space-size=1536" ` (1.5GiB) or bigger it works.
See [nodejs docs](https://nodejs.org/api/cli.html#--max-old-space-sizesize-in-megabytes)
Should I just add this?
