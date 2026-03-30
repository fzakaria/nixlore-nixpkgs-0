From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easyeffects: fails to start from DMS launcher
Date: Mon, 30 Mar 2026 17:20:33 +0000
Message-ID: <503520.c4156757355@nixpkgs.nixlore.dev>
In-Reply-To: <503520@nixpkgs.nixlore.dev>
References: <503520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503520#issuecomment-4156757355
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since DMS pass it's env to programs ran through their launcher then I'm not sure what we can do here.
Prefixing `systemd-run --user` like it was suggested in the issue you linked would be a correct way to "fix" this issue. I think it would be more complete too, since it could prevent similar issues with other programs.
