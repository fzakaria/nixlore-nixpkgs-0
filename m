From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages/baloo: add patches to prevent Baloo's crash loop
Date: Mon, 19 Oct 2026 11:32:43 +0000
Message-ID: <575961.c6266216214@nixpkgs.nixlore.dev>
In-Reply-To: <575961@nixpkgs.nixlore.dev>
References: <575961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575961#issuecomment-6266216214
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to rebuild baloo for this, we can just drop in the fix into the Plasma module.
