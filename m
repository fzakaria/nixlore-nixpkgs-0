From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkProtonBinDerivation: init
Date: Fri, 30 Oct 2026 04:46:10 +0000
Message-ID: <580401.c6515200225@nixpkgs.nixlore.dev>
In-Reply-To: <580401@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401#issuecomment-6515200225
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't tested yet, but looks good. We'll probably want to change update scripts so passthru versions can be updated (thinking of cachyos-proton).
> 
> Maybe another nice thing would be to have a declarative `user_settings.py`

Right now is just a custom updater per package, mainly because its different for each fork (annoyingly), but I can see if I can look into a way to consolidate it

as for user-settings.py, a module for that may be out of scope for this PR

im unsure how it would quite work as well given the nature of steam being an FHS program
