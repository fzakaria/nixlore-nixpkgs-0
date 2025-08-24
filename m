From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-later: remove
Date: Sun, 24 Aug 2025 18:18:08 +0000
Message-ID: <436531.rc2296759472@nixpkgs.nixlore.dev>
In-Reply-To: <436531.rc2296757925@nixpkgs.nixlore.dev>
References: <436531@nixpkgs.nixlore.dev> <436531.rc2296757925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436531#discussion_r2296759472
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -78,7 +78,6 @@ mapAliases ({
>    amiibo-py = throw "amiibo-py has been removed because the upstream repository was removed"; # Added 2025-01-13
>    ansible-base = throw "ansible-base has been removed, because it is end of life"; # added 2022-03-30
>    ansible-doctor = throw "ansible-doctor has been promoted to a top-level attribute name: `pkgs.ansible-doctor`"; # Added 2023-05-16
> -  ansible-later = throw "ansible-later has been promoted to a top-level attribute name: `pkgs.ansible-later`"; # Added 2023-05-16

I was thinking that too, but since this has been here for so long I thought that we might as well remove it
