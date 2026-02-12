From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtrack: 2025.1.86199 -> 2025.3.116116
Date: Thu, 12 Feb 2026 14:00:41 +0000
Message-ID: <480506.c3891131652@nixpkgs.nixlore.dev>
In-Reply-To: <480506@nixpkgs.nixlore.dev>
References: <480506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480506#issuecomment-3891131652
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently the hash of the docker image changed, so I'm not sure if the digest is enough (it should be?), but we can go forward with this

It's possible that I initially generated the hash on an Aarch64 system, as such got the hash of the arm64 image. I now added an explicit arch=amd64 and meta.platforms.
