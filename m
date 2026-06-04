From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: make mpv dependency optional
Date: Thu, 04 Jun 2026 22:11:22 +0000
Message-ID: <525593.c4626480077@nixpkgs.nixlore.dev>
In-Reply-To: <525593@nixpkgs.nixlore.dev>
References: <525593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525593#issuecomment-4626480077
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right about the null. An empty string works, although that's not pretty either. I think the conditional check (`mpv != null`) is a good compromise.

Is there a particular reason why you want to get rid of the mpv dependency?
