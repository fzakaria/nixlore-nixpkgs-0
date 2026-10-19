From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-headers: 5.86 -> 5.87
Date: Mon, 19 Oct 2026 15:33:16 +0000
Message-ID: <549379.c6271005064@nixpkgs.nixlore.dev>
In-Reply-To: <549379@nixpkgs.nixlore.dev>
References: <549379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549379#issuecomment-6271005064
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that's not what happened here. This broke the build of bluez on staging-next, which has since been fixed. We don't want to backport major BlueZ updates, because they come with behavior changes, which is not something you want on a stable branch.
