From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.V8: fix build by pinning nodejs to nodejs_22
Date: Sat, 17 Jan 2026 03:09:01 +0000
Message-ID: <480896.c3762566362@nixpkgs.nixlore.dev>
In-Reply-To: <480896@nixpkgs.nixlore.dev>
References: <480896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480896#issuecomment-3762566362
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95 as the current nodejs package maintainer, do you have any insight about this build failure with nodejs_24.libv8?
https://hydra.nixos.org/build/318794296/nixlog/24

(Do note that there are many "undefined reference" messages in a succeeding build as well, the actual final error is probably what's important)
