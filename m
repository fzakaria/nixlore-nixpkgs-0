From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 18:59:45 +0000
Message-ID: <451380.rc2479207213@nixpkgs.nixlore.dev>
In-Reply-To: <451380.rc2479191231@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.rc2479191231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2479207213
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -3,63 +3,41 @@
> [...]
> -    # needed for gstreamer https
> -    glib-networking
> -  ]
> -  ++ (with gst_all_1; [
> -    gst-plugins-base
> -    gst-plugins-good
> -    gstreamer
> -  ]);

That said, these deps seem like they are all that is missing.
Control icons and CJK fonts and stuff all seem to just work, and it does play with this code block püut back:
https://github.com/user-attachments/assets/7169becd-c43e-45ec-bce7-48a6da4ad40d
