From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] es-de: init at 3.4.1
Date: Fri, 20 Nov 2026 15:32:42 +0000
Message-ID: <552778.c7043520547@nixpkgs.nixlore.dev>
In-Reply-To: <552778@nixpkgs.nixlore.dev>
References: <552778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552778#issuecomment-7043520547
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, any comments on es-de being dependent on `libfreeimage`? Is that an issue or can we just package the AppImage?

In this case I think we should use the AppImage. Once/If upstream fixes the `libfreeimage` stuff we should look into moving to that.
