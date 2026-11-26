From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.5.0 -> 2.6.0
Date: Thu, 26 Nov 2026 01:57:04 +0000
Message-ID: <592639.c7180310902@nixpkgs.nixlore.dev>
In-Reply-To: <592639@nixpkgs.nixlore.dev>
References: <592639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592639#issuecomment-7180310902
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not yet enable use of the webui. For that we first have to figure out how we want to package that (wheter we want all garage builds to have that and the like).

I think it wouldn't hurt to do that, it's authenticating via the rpc token anyways. We could have a `withWebUI` boolean that users could override if they want to minimize closure sizes.
