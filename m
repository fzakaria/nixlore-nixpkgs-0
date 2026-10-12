From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depr: init at 0.1.0
Date: Mon, 12 Oct 2026 10:20:30 +0000
Message-ID: <573141.c6122300085@nixpkgs.nixlore.dev>
In-Reply-To: <573141@nixpkgs.nixlore.dev>
References: <573141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573141#issuecomment-6122300085
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

You can remove : `"-w"` and add `__structuredAttrs = true;`.
Also you can you can run `nixfmt` on your `package.nix` file.

Best Regards
