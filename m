From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: add philiptaron as maintainer
Date: Thu, 28 Aug 2025 13:02:09 +0000
Message-ID: <435405.c3233415820@nixpkgs.nixlore.dev>
In-Reply-To: <435405@nixpkgs.nixlore.dev>
References: <435405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435405#issuecomment-3233415820
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I reproduce it and I believe it's a kernel regression.

https://github.com/NixOS/nixpkgs/pull/437536#issuecomment-3228522523

To unblock matters perhaps we ought to turn off those tests (though they are testing real, relied-upon syscalls, so perhaps we should not do so)
