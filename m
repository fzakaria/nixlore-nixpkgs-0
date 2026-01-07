From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: juce_recommended_lto_flags -> ffat-lto-objects
Date: Wed, 07 Jan 2026 13:44:09 +0000
Message-ID: <477589.c3718966390@nixpkgs.nixlore.dev>
In-Reply-To: <477589@nixpkgs.nixlore.dev>
References: <477589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477589#issuecomment-3718966390
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE reproducibility:

This is above my paygrade.
I did some quick research on it, and it seems that indeed, sometimes lto hurts reproducability, but not always.
I don't know what to do with this.
Part of me thinks: if these packages initially would have built without stripping out lto, probably nobody would have cared.
But on the other hand reproducibility **is** a worthy goal...

Does nixpkgs remove lto in other places, to increase reproducibility?
