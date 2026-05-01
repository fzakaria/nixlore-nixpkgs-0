From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: move netbox plugins to package set
Date: Fri, 01 May 2026 14:50:54 +0000
Message-ID: <515498.c4359869704@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498#issuecomment-4359869704
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested in https://github.com/NixOS/nixpkgs/pull/482364 I'm trying to move the netbox plugins to a package set.

I'm unsure if I added the plugins to netbox_4_5 properly. Feel free to advise me on how to do this.

If this is being merged before netbox_4_4 has been removed, the plugins also need to be copied to netbox_4_4 and downgraded to the appropriate versions (see netbox compability matrix of individual plugin).
