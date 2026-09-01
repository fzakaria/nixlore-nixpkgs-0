From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.7.0
Date: Tue, 01 Sep 2026 17:27:33 +0000
Message-ID: <556651.c5497804182@nixpkgs.nixlore.dev>
In-Reply-To: <556651@nixpkgs.nixlore.dev>
References: <556651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556651#issuecomment-5497804182
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing can we switch from the module from using power-profiles-daemon to upstream recommended default of system76-power?
> 
> Provide it as an option? I have heard that power-profiles-daemon is the best of the bunch.

I mean technically it is an option just disable ``system76-power`` and enable ``power-profiles-daemon``. What I'm saying is just switch the default of ``power-profiles-daemon`` to ``system76-power`` like upstream suggests.
