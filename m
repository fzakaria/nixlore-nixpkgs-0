From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Mon, 01 Sep 2025 17:44:41 +0000
Message-ID: <435587.c3243005410@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3243005410
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frontear I think you are right that this is a distribution specific decision. The distributions which are designed for desktop use will typically want to set up so that services like bees / updated etc. get killed automatically and first so that the users interactive sessions don't get damaged. The distributions which are carrying out important file server tasks would quite likely want to have firefox killed in preference to some important server task. The decison *is a NixOS responsibility* and NixOS should probably have a configuration option to choose which policy it wants to pursue. 

BTW, I can't reopen this, even though I think it's not actually solved. If it can be accepted that it isn't actually fixed, could someone with permission to do that please do a reopen.
