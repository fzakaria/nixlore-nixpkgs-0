From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lockbook-desktop: crashes due to a linking error
Date: Tue, 15 Sep 2026 20:15:09 +0000
Message-ID: <563669.c5687468763@nixpkgs.nixlore.dev>
In-Reply-To: <563669@nixpkgs.nixlore.dev>
References: <563669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563669#issuecomment-5687468763
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting and giving lockbook a go.

Regarding the main issue:

I'm a bit confused, you linked the fixed PR which was indeed [backported to 26.05](https://github.com/NixOS/nixpkgs/pull/539954) successfully. So all you'd have to do is `(sudo?) nix-channel --update` and then you wouldn't need that additional expression. Another way for me to say this is you're trying 26.6.1 and 26.6.22 has the bugfix and is available on stable 26.05.
