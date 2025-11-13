From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: 1.9.0 -> 1.10.0
Date: Thu, 13 Nov 2025 05:41:51 +0000
Message-ID: <461152.r3457573911@nixpkgs.nixlore.dev>
In-Reply-To: <461152@nixpkgs.nixlore.dev>
References: <461152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461152#pullrequestreview-3457573911
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For darwin, there is a breaking change.  If that is a breaking change for users (I am not a darwin user so I am not sure), we need to:
- postpone the merge according to the 25.11 [release schedule][1]
- mention the breaking change in "Nixpkgs Release Notes" following the PR template
  > Package update: when the change is major or breaking.

[1]: https://www.github.com/NixOS/nixpkgs/issues/443568
