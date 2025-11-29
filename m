From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.35.2 -> 1.36.2
Date: Sat, 29 Nov 2025 01:36:01 +0000
Message-ID: <466126.c3590799368@nixpkgs.nixlore.dev>
In-Reply-To: <466126@nixpkgs.nixlore.dev>
References: <466126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466126#issuecomment-3590799368
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think realistically this is the only good option for dealing with this; I'm not super happy with just using the binary Go but we don't really have much of a choice.

I think in the short term future we'll just have to take a less strict approach to this anyway; later versions of Bazel make repo overriding a bit easier and we can revisit this then.
