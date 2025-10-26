From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: fix update script
Date: Sun, 26 Oct 2025 23:05:24 +0000
Message-ID: <453692.r3381481002@nixpkgs.nixlore.dev>
In-Reply-To: <453692@nixpkgs.nixlore.dev>
References: <453692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453692#pullrequestreview-3381481002
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have to agree with @eljamm on this one. This is a lot of change for no reason.
This issue seems to stem from the fact that "pname" is required for nix-update now.
I have created a new pr that does that and also updates the package.
