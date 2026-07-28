From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] papra: 26.4.0 -> 26.6.1
Date: Tue, 28 Jul 2026 23:11:36 +0000
Message-ID: <546691.r4802593178@nixpkgs.nixlore.dev>
In-Reply-To: <546691@nixpkgs.nixlore.dev>
References: <546691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546691#pullrequestreview-4802593178
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we also backport the papra module changes? I think currently it would wrap the migrate script with tsx, and running that with tsx doesn't seem to work.
