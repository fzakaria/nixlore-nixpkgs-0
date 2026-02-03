From: "sinrohit-desco" <sinrohit-desco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(meld): fix double wrapping
Date: Tue, 03 Feb 2026 09:50:03 +0000
Message-ID: <486500.c3840252284@nixpkgs.nixlore.dev>
In-Reply-To: <486500@nixpkgs.nixlore.dev>
References: <486500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486500#issuecomment-3840252284
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > meld segfaults when DISPLAY is not set.
> 
> Not sure what this has to do with double wrapping.
> 
I believe here double wrapping was leading to inconsistent GTK/GIO environment setup, which can potentially cause crashes in headless environments (when DISPLAY is unset).
