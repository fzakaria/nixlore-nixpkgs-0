From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7/10.aotriton: add filtered log build log output
Date: Tue, 08 Dec 2026 18:11:01 +0000
Message-ID: <598716.c7526399673@nixpkgs.nixlore.dev>
In-Reply-To: <598716@nixpkgs.nixlore.dev>
References: <598716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598716#issuecomment-7526399673
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If dumb mode is implemented by the hook, and it supposedly helps to reduce interactive logs noise, why not just remove custom install phases and rely on the hook?

Well, even in dumb mode 246049 ninja status lines are quite massive... Not sure if each compilation target produces some output which counts towards the limit. It might work, but I don't really want to rebuild to verify 😅 This approach is probably safer.
