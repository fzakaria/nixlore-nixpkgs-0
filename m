From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: add runtime support for kirigami
Date: Mon, 13 Jul 2026 15:22:54 +0000
Message-ID: <541422.c4959583689@nixpkgs.nixlore.dev>
In-Reply-To: <541422@nixpkgs.nixlore.dev>
References: <541422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541422#issuecomment-4959583689
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you're using KDE with some theme that is inducing this runtime dependency on nheko, but nheko itself doesn't really depend on this. I doubt this is the right solution, besides this adds 1.2GB to the closure...
