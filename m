From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 14:42:11 +0000
Message-ID: <430490.c3155518098@nixpkgs.nixlore.dev>
In-Reply-To: <430490@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#issuecomment-3155518098
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some things, like creating a directory, are better to do as a startup script iirc, because then it also works at nixos-rebuild switch time.

Given that this gets imported into a "traditional" NixOS evaluation, I'm not sure I follow here?
`systemd-tmpfiles-resetup.service` is required by `sysinit-reactivation.target`, so this will happen at activation time.

> i guess there was a misunderstanding - as stated i know how to build the manual... i don't know where to look for rendered modular services options, though

Sowwy, I was too quick to try helping before I realized this is a different kind of module :see_no_evil:
