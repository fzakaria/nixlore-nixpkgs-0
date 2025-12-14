From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] modemmanager: update to 1.24.2
Date: Sun, 14 Dec 2025 08:54:18 +0000
Message-ID: <470554.c3650499600@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554#issuecomment-3650499600
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe what is happening here is that there are a lot of dependencies on modemmanager, which have to be rebuilt after my change to modemmanager.

There are so many, so need to download a large amount.

But a number of these look broken due to unrelated reasons, so I can't build them.

I think the actual change I made here is correct. But maybe I need to stick to nixos 25.05 on this computer for now.
