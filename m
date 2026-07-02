From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lux-cli: 0.32.0 -> 0.33.3
Date: Thu, 02 Jul 2026 14:17:12 +0000
Message-ID: <535002.c4866735853@nixpkgs.nixlore.dev>
In-Reply-To: <535002@nixpkgs.nixlore.dev>
References: <535002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535002#issuecomment-4866735853
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> latest version seem to build failure for me:

Can reproduce on x86_64-linux. Looking into it...
Not sure why it's failing all of a sudden (this never used to be an issue). It seems like it can't find the test resources.

- https://github.com/lumen-oss/lux/pull/1646
