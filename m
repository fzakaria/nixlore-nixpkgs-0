From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] louvre: fix build
Date: Tue, 10 Nov 2026 15:32:25 +0000
Message-ID: <585989.c6771536556@nixpkgs.nixlore.dev>
In-Reply-To: <585989@nixpkgs.nixlore.dev>
References: <585989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585989#issuecomment-6771536556
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially thought pulling in the patches (like
https://github.com/CuarzoSoftware/Louvre/commit/3463e5dd557ae95b9a413c768f160d92e960c549)
from upstream would make sense, but since the latest tag is so old, they
don't apply cleanly anymore. So combining them into one, like you did,
seems to make the most sense.
