From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: add patch jar to fix terracotta
Date: Thu, 27 Nov 2025 00:46:08 +0000
Message-ID: <465171.rc2566802892@nixpkgs.nixlore.dev>
In-Reply-To: <465171.rc2565734320@nixpkgs.nixlore.dev>
References: <465171@nixpkgs.nixlore.dev> <465171.rc2565734320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465171#discussion_r2566802892
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/0003-nix-skip-terracotta-existence-check-on-darwin.patch b/pkgs/by-name/hm/hmcl/0003-nix-skip-terracotta-existence-check-on-darwin.patch
> @@ -0,0 +1,27 @@
> [...]
> +@@ -45,10 +45,6 @@ public final class MacOSProvider implements ITerracottaProvider {
> +     public Status status() throws IOException {
> +         assert binary != null;
> +
> +-        if (!Files.exists(Path.of("/Applications/terracotta.app"))) {
> +-            return Status.NOT_EXIST;
> +-        }
> +-

Not sure what to do with it, is it like a systemd service or a systemd-user service?
