From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Fri, 14 Nov 2025 06:13:15 +0000
Message-ID: <460970.rc2525904904@nixpkgs.nixlore.dev>
In-Reply-To: <460970.rc2525393097@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev> <460970.rc2525393097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2525904904
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

I see that now, I've compiled out `libxml2` which notably means things like the `eww` package doesn't work. libxml2 only adds 1.4 MB to the closure so it could probably just be added to ensure that eww works. 

![emacs-small-xml](https://github.com/user-attachments/assets/bccf21d9-c440-4c66-afef-a5879dbf29db)
