From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimetora: init at 1.5.3
Date: Sun, 06 Dec 2026 22:34:05 +0000
Message-ID: <593281.rc4819214032@nixpkgs.nixlore.dev>
In-Reply-To: <593281.patch.5c23b0a2fd35@nixpkgs.nixlore.dev>
References: <593281@nixpkgs.nixlore.dev> <593281.patch.5c23b0a2fd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593281#discussion_r4819214032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimetora/server-addr.patch b/pkgs/by-name/sl/slimetora/server-addr.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 67644b0..c0c74fb 100644
> +--- a/src/main.ts
> ++++ b/src/main.ts
> +@@ -48,7 +48,7 @@ let firstLaunch = false;
> + let isClosing = false;
> + let hasInitializedLogDir = false;
> + let foundSlimeVR = false;
> +-let serverAddress = "255.255.255.255";

That is a mutlicast address, right?
