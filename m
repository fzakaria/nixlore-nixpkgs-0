From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemonade-ai: init at 10.8.1, nixos/lemonade-ai: init
Date: Thu, 12 Mar 2026 16:51:50 +0000
Message-ID: <498314.c4048341378@nixpkgs.nixlore.dev>
In-Reply-To: <498314@nixpkgs.nixlore.dev>
References: <498314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498314#issuecomment-4048341378
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if environment variable `LEMONADE_FLM_LINUX_BETA=1` was set. Would be nice if your module included flags to enable that.

n/m, this seems unnecessary since Lemonade 10.0.0, which supports FastFlowLM 0.9.35:
* https://github.com/lemonade-sdk/lemonade/releases/tag/v10.0.0
* https://github.com/lemonade-sdk/lemonade/pull/1233
