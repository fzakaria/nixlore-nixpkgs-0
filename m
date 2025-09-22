From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.2.0 -> 1.3.2
Date: Mon, 22 Sep 2025 14:23:40 +0000
Message-ID: <445032.c3319357473@nixpkgs.nixlore.dev>
In-Reply-To: <445032@nixpkgs.nixlore.dev>
References: <445032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445032#issuecomment-3319357473
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msgilligan it looks like it's a test failing on macOs because the package configured `doCheck = true` which I don't find very useful for java projects tbh. If you have the time and energy to get to the bottom of this, please go ahead. If not I would be okay with not running the tests, which will also significantly speed up building this package.
