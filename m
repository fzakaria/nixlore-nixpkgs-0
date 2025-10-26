From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vicinae: init at 0.15.5
Date: Sun, 26 Oct 2025 17:00:24 +0000
Message-ID: <451675.rc2463921396@nixpkgs.nixlore.dev>
In-Reply-To: <451675.rc2463865924@nixpkgs.nixlore.dev>
References: <451675@nixpkgs.nixlore.dev> <451675.rc2463865924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451675#discussion_r2463921396
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    }"
> +  ];
> +
> +  meta = {
> +    description = "A focused launcher for your desktop — native, fast, extensible";
> +    homepage = "https://github.com/vicinaehq/vicinae";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ zstg ];

I'd be willing to handle updates and such if necessary, but I have not maintained nixpkgs packages before, and so would need to be added to the maintainer-list. If you could do that on top of this PR, we can provide a patch, or we could open a quick PR just to add us as a maintainer.

Patch to maintainer list
```patch
From 833511c8a8feafc0d05be8a0836bbaa0f7cc4a1a Mon Sep 17 00:00:00 2001
From: dawnofmidnight <dawnofmidnight@duck.com>
Date: Sun, 26 Oct 2025 12:45:09 -0400
Subject: [PATCH] maintainers: add dawnofmidnight

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bb777bcd9e45..526567194b82 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5960,6 +5960,12 @@
     githubId = 49904992;
     name = "Dawid Sowa";
   };
+  dawnofmidnight = {
+    email = "dawnofmidnight@duck.com";
+    github = "dawnofmidnight";
+    githubId = 78233879;
+    name = "whispers";
+  };
   dawoox = {
     email = "contact@antoinebellanger.fr";
     github = "Dawoox";
--
2.51.0
```
