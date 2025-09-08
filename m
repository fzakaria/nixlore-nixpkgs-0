From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox-GuestAdditions: VMSVGA broken again in unstable
Date: Mon, 08 Sep 2025 16:19:03 +0000
Message-ID: <432883.c3267041340@nixpkgs.nixlore.dev>
In-Reply-To: <432883@nixpkgs.nixlore.dev>
References: <432883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432883#issuecomment-3267041340
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this would mean that there'd be no fix for [#396378](https://github.com/NixOS/nixpkgs/issues/396378) in NixOS 25.11?

I'm assuming this driver will be removed at some point since it looks like the underlying feature set on which it depends to function correctly was removed entirely from Mesa.  But that's just my interpretation of things.  I'm not speaking from any source of truth on the matter.
