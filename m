From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: move netbox plugins to package set
Date: Mon, 04 May 2026 19:46:46 +0000
Message-ID: <515498.c4374000887@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498#issuecomment-4374000887
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I finally got it. So should we copy the plugins to netbox_4_4, to use the correct versions for the current netbox version on nixpkgs-25.11 or do we ignore this, as it's being upgraded to netbox_4_5 in a few weeks anyway?
These packages got updated by this (https://github.com/NixOS/nixpkgs/pull/482364) bulk update, which was the reason why I opened this pr.
