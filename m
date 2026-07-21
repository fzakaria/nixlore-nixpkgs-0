From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OFFIS DCMTK storescp storescp.cc executeOnEndOfStudy os command injection
Date: Tue, 21 Jul 2026 17:59:59 +0000
Message-ID: <543762.c5037350914@nixpkgs.nixlore.dev>
In-Reply-To: <543762@nixpkgs.nixlore.dev>
References: <543762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543762#issuecomment-5037350914
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse Thanks for linking #543762. Release 26.05 still includes the affected dcmtk 3.6.9. 
The exact change from the master branch cannot be used there because it also contains a non-security copyright hunk that does not apply to 3.6.9. So we need to create a separate backport for the stable branch. Could you make this link non-closing, so #543762 stays open until the stable backport is merged?
