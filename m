From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: patch CVE-2026-11850
Date: Tue, 16 Jun 2026 15:14:52 +0000
Message-ID: <531513.c4720340796@nixpkgs.nixlore.dev>
In-Reply-To: <531513@nixpkgs.nixlore.dev>
References: <531513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531513#issuecomment-4720340796
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got curious and wanted to know if we'd missed it, or if it was an unknown.

>  NVD Published Date: 06/11/2026

So published about a week later. Other than looking carefully at every commit of their stable release branch, and understanding the implications, I don't think this one could have been caught at the time.

Though reading the description and seeing *“The security impact is negligible”*, I think I might have seen it, and thought it wasn't worth suggesting it, when already I was suggesting some additional changes on top of the version update. :sweat_smile:
