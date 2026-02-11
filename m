From: "turian" <turian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolt: 1.59.10 -> 1.81.2
Date: Wed, 11 Feb 2026 16:33:21 +0000
Message-ID: <489380.c3885572374@nixpkgs.nixlore.dev>
In-Reply-To: <489380@nixpkgs.nixlore.dev>
References: <489380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489380#issuecomment-3885572374
X-GitHub-Login: turian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Good call — updated to v1.81.2 in the latest push, which is a big jump from v1.59.10.

I went with v1.81.2 rather than v1.81.7 because v1.81.3+ requires Go >= 1.25.6, which is still in staging-next (#480465). Happy to do a follow-up bump once that lands on master.
